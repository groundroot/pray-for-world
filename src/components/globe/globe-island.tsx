// globe-island — 인터랙티브 3D 지구본 (클라이언트 전용)
// react-globe.gl (three.js) — 드래그/터치 회전 내장 + 천천히 자동회전
// 디자인 설정: ./globe-config.ts (중앙 관리)
"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import { useRouter } from "next/navigation";
import dynamic from "next/dynamic";
import { MeshPhongMaterial } from "three";
import type { GlobeMethods } from "react-globe.gl";
import { GLOBE_CONFIG } from "./globe-config";
import { createGlowPass } from "./glow-pass";

// SSR 불가 — 클라이언트에서만 로드 (three.js 포함)
const Globe = dynamic(() => import("react-globe.gl"), {
  ssr: false,
  loading: () => (
    <div className="flex h-full w-full items-center justify-center">
      <div className="h-32 w-32 animate-pulse rounded-full bg-slate-800/60" />
    </div>
  ),
});

type CountryFeature = {
  type: "Feature";
  properties: {
    ISO_A2?: string;
    ADMIN?: string;
    NAME?: string;
  };
  geometry: unknown;
};

const WIRE = GLOBE_CONFIG.wire;

/** 별·부유 입자 — 구각에 균등 분포. 모듈 로드 시 한 번만 만든다. */
const PARTICLE_SETS = (() => {
  const { enabled, count, minAltitude, maxAltitude } = GLOBE_CONFIG.particles;
  if (!enabled) return [];

  // 고정 시드 LCG — 리로드마다 별자리가 바뀌면 산만하다
  let seed = 20260817;
  const rand = () => ((seed = (seed * 1664525 + 1013904223) >>> 0) / 4294967296);

  const list = Array.from({ length: count }, () => ({
    // asin(2u-1)이라야 구면에 균등하다. lat을 그냥 균등 추출하면 극에 몰린다.
    lat: (Math.asin(2 * rand() - 1) * 180) / Math.PI,
    lng: rand() * 360 - 180,
    alt: minAltitude + rand() * (maxAltitude - minAltitude),
  }));

  return [{ list }];
})();

/** 기도 wire의 한 호. `line`은 상시 점등, `dot`은 선을 따라 흐르는 기도 dot. */
type ArcDatum = {
  startLat: number;
  startLng: number;
  endLat: number;
  endLng: number;
  kind: "line" | "dot";
  dots: number; // 이 호 위를 동시에 흐르는 dot 개수 (= 기도 이벤트 수)
};

const isLine = (d: object) => (d as ArcDatum).kind === "line";

const GLOBE_MATERIAL = new MeshPhongMaterial({
  color: GLOBE_CONFIG.sphere.color,
  transparent: GLOBE_CONFIG.sphere.transparent,
  opacity: GLOBE_CONFIG.sphere.opacity,
});

/** GeoJSON Polygon/MultiPolygon의 bbox 중심 좌표 계산 */
function getGeometryCenter(geometry: unknown): { lat: number; lng: number } {
  const coords = (geometry as { coordinates?: unknown[] })?.coordinates;
  if (!Array.isArray(coords) || coords.length === 0) return { lat: 0, lng: 0 };

  let minLat = Infinity;
  let maxLat = -Infinity;
  let minLng = Infinity;
  let maxLng = -Infinity;
  let hasPoint = false;

  const walk = (ring: unknown) => {
    if (!Array.isArray(ring)) return;
    for (const point of ring) {
      if (Array.isArray(point) && typeof point[0] === "number" && typeof point[1] === "number") {
        hasPoint = true;
        const [lng, lat] = point;
        if (lng < minLng) minLng = lng;
        if (lng > maxLng) maxLng = lng;
        if (lat < minLat) minLat = lat;
        if (lat > maxLat) maxLat = lat;
      } else {
        walk(point);
      }
    }
  };
  walk(coords);

  if (!hasPoint) return { lat: 0, lng: 0 };
  return { lat: (minLat + maxLat) / 2, lng: (minLng + maxLng) / 2 };
}

export function GlobeIsland({
  countries,
  activeCodes,
  locale,
  title,
  subtitle,
  hint,
  className,
  wirePairs = [],
}: {
  countries: CountryFeature[];
  activeCodes: Set<string>;
  locale: string;
  title: string;
  subtitle: string;
  hint: string;
  className?: string;
  wirePairs?: Array<{
    from: string;
    to: string;
    fromLat: number;
    fromLng: number;
    toLat: number;
    toLng: number;
    events: number;
  }>;
}) {
  const router = useRouter();
  const containerRef = useRef<HTMLDivElement>(null);
  const globeRef = useRef<GlobeMethods>(undefined);
  const [size, setSize] = useState({ width: 0, height: 0 });
  const [altitude, setAltitude] = useState(2.5); // 줌 레벨 (지구본 반경 배수)

  // 컨테이너 크기 추적 (반응형)
  useEffect(() => {
    const el = containerRef.current;
    if (!el) return;
    const update = () => {
      const rect = el.getBoundingClientRect();
      setSize({ width: rect.width, height: rect.height });
    };
    update();
    const observer = new ResizeObserver(update);
    observer.observe(el);
    return () => observer.disconnect();
  }, []);

  // 후처리 — 레퍼런스 영상 분위기의 핵심. globe.gl이 이미 EffectComposer를 렌더 경로에
  // 두고 있으므로 패스만 추가하면 된다 (추가 의존성 없음).
  // 크기가 확정된 뒤 한 번만 붙인다.
  useEffect(() => {
    const globe = globeRef.current;
    if (!globe || size.width === 0) return;

    const composer = globe.postProcessingComposer();

    // DPR 상한 — three-render-objects가 Math.min(2, dpr)로 고정하므로 여기서 다시 낮춘다.
    // renderer와 composer 양쪽에 걸어야 후처리 렌더타깃도 같이 줄어든다.
    const dpr = Math.min(GLOBE_CONFIG.dprCap, window.devicePixelRatio);
    globe.renderer().setPixelRatio(dpr);
    composer.setPixelRatio(dpr);

    const { enabled, ...glowOptions } = GLOBE_CONFIG.glow;
    if (!enabled) return;

    // 패스 1개만 추가한다 (UnrealBloomPass는 10회 이상 돌았다)
    const glow = createGlowPass(size.width * dpr, size.height * dpr, glowOptions);
    composer.addPass(glow);

    return () => {
      composer.removePass(glow);
      glow.dispose();
    };
    // 크기가 바뀌면 패스를 다시 만든다 (해상도가 uTexel에 상수로 들어간다)
  }, [size.width, size.height]);

  // 자동 회전 — worldmonitor 패턴 참고 (모바일 전용, 드래그 후 60초 재개)
  useEffect(() => {
    const controls = globeRef.current?.controls();
    if (!controls) return;

    const isDesktop = window.matchMedia("(min-width: 768px)").matches;
    controls.autoRotate = !isDesktop;
    controls.autoRotateSpeed = GLOBE_CONFIG.rotation.autoRotateSpeed;
    controls.enablePan = false;
    controls.enableZoom = true;
    controls.zoomSpeed = GLOBE_CONFIG.rotation.zoomSpeed;
    controls.minDistance = GLOBE_CONFIG.rotation.minDistance;
    controls.maxDistance = GLOBE_CONFIG.rotation.maxDistance;
    controls.enableDamping = !isDesktop;

    let resumeTimer: ReturnType<typeof setTimeout> | null = null;
    const pause = () => {
      controls.autoRotate = false;
      if (resumeTimer) clearTimeout(resumeTimer);
      resumeTimer = setTimeout(() => {
        controls.autoRotate = !window.matchMedia("(min-width: 768px)").matches;
      }, 60_000);
    };
    controls.addEventListener("start", pause);
    return () => {
      controls.removeEventListener("start", pause);
      if (resumeTimer) clearTimeout(resumeTimer);
    };
  }, []);

  const isActive = (d: CountryFeature) =>
    !!d.properties.ISO_A2 && activeCodes.has(d.properties.ISO_A2);

  // 기도 wire — 쌍마다 호(arc) 2개를 겹쳐 놓는다.
  //  · line: 대시 없이 상시 점등 (연결이 계속 보이는 선)
  //  · dot : 같은 경로 위를 흐르는 짧은 대시 = 기도 dot. 이벤트 수만큼 동시에 흐른다.
  //          대시 주기를 1/n로 잡으면 호 위에 dot이 n개 균등 배치된다.
  //
  // 반드시 메모해야 한다. 회전 중에는 onZoom이 매 프레임 발화해 리렌더가 일어나는데,
  // 배열을 새로 만들면 globe.gl이 이를 새 데이터로 보고 호를 전부 파기·재생성한다.
  // 그게 "움직일 때 wire가 사라졌다 다시 그려지는" 현상의 원인이었다.
  const arcs: ArcDatum[] = useMemo(
    () =>
      wirePairs.flatMap((p) => {
        const base = {
          startLat: p.fromLat,
          startLng: p.fromLng,
          endLat: p.toLat,
          endLng: p.toLng,
          dots: Math.min(WIRE.dot.maxPerWire, Math.max(1, p.events)),
        };
        return [
          { ...base, kind: "line" as const },
          { ...base, kind: "dot" as const },
        ];
      }),
    [wirePairs]
  );

  // 도착 국가(비기독교)에 펄스 링 (기도 대상 강조) — 같은 이유로 메모한다
  const rings = useMemo(
    () => wirePairs.map((p) => ({ lat: p.toLat, lng: p.toLng })),
    [wirePairs]
  );

  // 정보 있는 국가 이름 라벨
  // altitude가 바뀔 때마다 배열을 새로 만들면 라벨 DOM이 통째로 재생성되므로 메모한다.
  const labels = useMemo(
    () =>
      countries
        .filter((f) => f.properties.ISO_A2 && activeCodes.has(f.properties.ISO_A2))
        .map((f) => {
          const name = f.properties.NAME ?? f.properties.ADMIN ?? f.properties.ISO_A2 ?? "";
          const center = getGeometryCenter(f.geometry);
          return {
            name,
            code: f.properties.ISO_A2,
            lat: center.lat,
            lng: center.lng,
          };
        })
        .filter((l) => l.lat != null && l.lng != null),
    [countries, activeCodes]
  );

  // 줌 레벨 → 라벨 px. altitude가 클수록(멀수록) 작아진다.
  // CSS 변수로 넘겨 라벨 DOM 재생성 없이 크기만 갱신한다.
  const labelPx = Math.min(
    GLOBE_CONFIG.labels.maxPx,
    Math.max(GLOBE_CONFIG.labels.minPx, GLOBE_CONFIG.labels.scalePx / altitude)
  );

  return (
    <section
      ref={containerRef}
      className={className}
      style={{ "--globe-label-size": `${labelPx}px` } as React.CSSProperties}
    >
      {size.width > 0 && (
        <Globe
          ref={globeRef}
          width={size.width}
          height={size.height}
          backgroundColor="rgba(0,0,0,0)"
          showAtmosphere
          atmosphereColor={GLOBE_CONFIG.sphere.atmosphereColor}
          atmosphereAltitude={GLOBE_CONFIG.sphere.atmosphereAltitude}
          globeMaterial={GLOBE_MATERIAL}
          polygonsData={countries}
          polygonAltitude={(d) =>
            isActive(d as CountryFeature)
              ? GLOBE_CONFIG.polygons.activeAltitude
              : GLOBE_CONFIG.polygons.baseAltitude
          }
          polygonCapColor={(d) =>
            isActive(d as CountryFeature)
              ? GLOBE_CONFIG.polygons.activeColor
              : GLOBE_CONFIG.polygons.baseColor
          }
          polygonSideColor={() => GLOBE_CONFIG.polygons.sideColor}
          polygonStrokeColor={(d) =>
            isActive(d as CountryFeature)
              ? GLOBE_CONFIG.polygons.activeStroke
              : GLOBE_CONFIG.polygons.strokeColor
          }
          polygonLabel={(d) => {
            const props = (d as CountryFeature).properties;
            const name = props.NAME ?? props.ADMIN ?? "";
            return `<b>${name}</b>`;
          }}
          onPolygonClick={(d) => {
            const code = (d as CountryFeature).properties.ISO_A2;
            if (code) router.push(`/${locale}/world/${code.toLowerCase()}`);
          }}
          // 기도 wire — 상시 점등 라인 + 그 위를 흐르는 기도 dot
          arcsData={arcs}
          arcAltitude={() => null} // null → altitudeAutoScale 사용 (호 길이 비례)
          arcAltitudeAutoScale={() => WIRE.altitudeScale}
          arcColor={(d: object) => (isLine(d) ? WIRE.line.color : WIRE.dot.color)}
          arcStroke={(d) => (isLine(d) ? WIRE.line.stroke : WIRE.dot.stroke)}
          arcDashLength={(d) => (isLine(d) ? 1 : WIRE.dot.length)}
          arcDashGap={(d) =>
            isLine(d) ? 0 : Math.max(0, 1 / (d as ArcDatum).dots - WIRE.dot.length)
          }
          arcDashAnimateTime={(d) =>
            isLine(d) ? 0 : WIRE.dot.travelTime / (d as ArcDatum).dots
          }
          // 별·부유 입자 (배경 깊이감)
          particlesData={PARTICLE_SETS}
          particlesList={(d) => (d as { list: object[] }).list}
          particleLat={(d) => (d as { lat: number }).lat}
          particleLng={(d) => (d as { lng: number }).lng}
          particleAltitude={(d) => (d as { alt: number }).alt}
          particlesSize={GLOBE_CONFIG.particles.size}
          particlesSizeAttenuation
          particlesColor={() => GLOBE_CONFIG.particles.color}
          // 도착 국가 펄스 링
          ringsData={rings}
          ringColor={() => GLOBE_CONFIG.rings.color}
          ringMaxRadius={GLOBE_CONFIG.rings.maxRadius}
          ringPropagationSpeed={GLOBE_CONFIG.rings.propagationSpeed}
          ringRepeatPeriod={GLOBE_CONFIG.rings.repeatPeriod}
          // 국가 이름 라벨 — HTML 요소 레이어 (React 19 호환)
          htmlElementsData={labels}
          htmlLat={(d) => (d as { lat: number }).lat}
          htmlLng={(d) => (d as { lng: number }).lng}
          htmlAltitude={() => 0.02}
          htmlElement={(d) => {
            const el = document.createElement("div");
            el.textContent = (d as { name: string }).name;
            el.style.cssText = `
              color: rgba(255,255,255,0.92);
              font-size: var(--globe-label-size, 12px);
              font-weight: 500;
              text-shadow: 0 1px 4px rgba(0,0,0,0.8);
              pointer-events: none;
              white-space: nowrap;
              transition: font-size 0.3s ease;
            `;
            return el;
          }}
          htmlTransitionDuration={300}
          // onZoom은 회전 중에도 매 프레임 발화한다. altitude를 그대로 state에 넣으면
          // 부동소수 흔들림만으로 리렌더가 계속 발생하므로, 라벨 크기가 눈에 띄게
          // 달라질 만큼(1% 이상) 변했을 때만 갱신한다.
          onZoom={(pov) =>
            setAltitude((prev) =>
              Math.abs(pov.altitude - prev) / prev > 0.01 ? pov.altitude : prev
            )
          }
          rendererConfig={{ antialias: true, alpha: true }}
        />
      )}

      {/* 오버레이 헤더 */}
      <div className="pointer-events-none absolute inset-x-0 top-0 flex flex-col items-center gap-1 p-4 text-center">
        <h2 className="text-lg font-semibold text-foreground">{title}</h2>
        <p className="text-sm text-muted-foreground">{subtitle}</p>
        <p className="mt-1 text-xs text-muted-foreground/70">{hint}</p>
      </div>
    </section>
  );
}
