// globe-island — 인터랙티브 3D 지구본 (클라이언트 전용)
// react-globe.gl (three.js) — 드래그/터치 회전 내장 + 천천히 자동회전
// 디자인 설정: ./globe-config.ts (중앙 관리)
"use client";

import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import { useRouter } from "next/navigation";
import dynamic from "next/dynamic";
import type { GlobeMethods } from "react-globe.gl";
import { GLOBE_CONFIG } from "./globe-config";
import { createGlowPass } from "./glow-pass";
import { createDayNightMaterial } from "./day-night-material";
import { sunSubPoint, moonSubPoint, toDirection } from "./celestial";
import { createMoon } from "./moon";
import { createPrayerFlow } from "./prayer-flow";
import { createAdminLines } from "./admin-lines";
import { createCityPoints } from "./city-points";
import type { DisasterEvent } from "@/lib/data-access/disasters/gdacs";

// SSR 불가 — 클라이언트에서만 로드 (three.js 포함)
const Globe = dynamic(() => import("react-globe.gl"), {
  ssr: false,
  loading: () => (
    <div className="flex h-full w-full items-center justify-center">
      <div className="h-32 w-32 animate-pulse rounded-full bg-slate-800/60" />
    </div>
  ),
});

export type CountryFeature = {
  type: "Feature";
  properties: {
    ISO_A2?: string;
    ISO_A2_EH?: string;
    ADMIN?: string;
    NAME?: string;
  };
  geometry: unknown;
};

/**
 * ISO2 코드. Natural Earth는 프랑스·노르웨이의 ISO_A2를 "-99"로 비워 두고
 * 실제 코드는 ISO_A2_EH에 넣는다. 코드가 없는 지역은 null.
 */
const isoCode = ({ properties: p }: CountryFeature) =>
  [p.ISO_A2, p.ISO_A2_EH].find((code) => code && code !== "-99") ?? null;

const WIRE = GLOBE_CONFIG.wire;

/** 파티클 세트 — 세트 단위로 색·크기가 정해지므로 별과 도시 구간을 각각 세트로 만든다. */
type ParticleSet = {
  list: Array<{ lat: number; lng: number; alt: number }>;
  size: number;
  color: string;
};

/** 별·부유 입자 — 구각에 균등 분포. 모듈 로드 시 한 번만 만든다. */
const STAR_SETS: ParticleSet[] = (() => {
  const { enabled, count, minAltitude, maxAltitude, size, color } = GLOBE_CONFIG.particles;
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

  return [{ list, size, color }];
})();

/** public/data/cities.json 한 행 (n=이름, y=위도, x=경도, p=인구, c=ISO2, cap=수도) */
export type City = { n: string; y: number; x: number; p: number; c: string | null; cap?: 1 };

// 실시간 낮/밤 지표면.
// TextureLoader는 document를 쓰므로 모듈 최상위에서 만들면 SSR에서 터진다.
// 클라이언트에서 처음 필요할 때 한 번만 만든다.
let globeMaterial: ReturnType<typeof createDayNightMaterial> | null = null;
function getGlobeMaterial() {
  if (typeof window === "undefined") return undefined;
  globeMaterial ??= createDayNightMaterial(GLOBE_CONFIG.dayNight);
  return globeMaterial;
}

type LngLat = [number, number];

/** 링의 넓이(신발끈 공식). 크기 비교에만 쓰므로 도(degree) 단위 그대로 둔다. */
function ringArea(ring: LngLat[]): number {
  let a = 0;
  for (let i = 0, j = ring.length - 1; i < ring.length; j = i++) {
    a += ring[j][0] * ring[i][1] - ring[i][0] * ring[j][1];
  }
  return Math.abs(a) / 2;
}

/**
 * 라벨을 놓을 좌표 — GeoJSON에서 가장 큰 링 하나의 bbox 중심.
 *
 * 전체 좌표의 bbox를 쓰면 두 가지로 어긋난다.
 *  · 날짜변경선을 넘는 나라는 minLng≈-180, maxLng≈+180 → 중심 0°.
 *    피지 라벨이 실제로 남대서양 한복판에 찍혔다 (러시아·뉴질랜드·키리바시도 같은 오류).
 *  · 본토에서 멀리 떨어진 해외 영토가 라벨을 바다로 끌고 간다 (프랑스 → 남아메리카).
 * 가장 큰 링만 쓰면 둘 다 사라진다.
 */
function getGeometryCenter(geometry: unknown): { lat: number; lng: number } {
  let best: LngLat[] = [];
  let bestArea = -1;

  const walk = (node: unknown) => {
    if (!Array.isArray(node) || node.length === 0) return;
    const first = node[0];
    // node가 링([[lng,lat], ...])인가?
    if (Array.isArray(first) && typeof first[0] === "number" && typeof first[1] === "number") {
      const ring = node as LngLat[];
      const area = ringArea(ring);
      if (area > bestArea) {
        bestArea = area;
        best = ring;
      }
      return;
    }
    for (const child of node) walk(child);
  };
  walk((geometry as { coordinates?: unknown })?.coordinates);

  if (best.length === 0) return { lat: 0, lng: 0 };

  let minLat = Infinity;
  let maxLat = -Infinity;
  let minLng = Infinity;
  let maxLng = -Infinity;
  for (const [lng, lat] of best) {
    if (lng < minLng) minLng = lng;
    if (lng > maxLng) maxLng = lng;
    if (lat < minLat) minLat = lat;
    if (lat > maxLat) maxLat = lat;
  }
  return { lat: (minLat + maxLat) / 2, lng: (minLng + maxLng) / 2 };
}

// ────────────────────────────────────────────────────────────────────────────
// globe.gl accessor — 전부 모듈 스코프에 둔다.
//
// react-kapsule은 prop을 identity로 비교해 바뀐 것만 세터를 부르는데
// (react-kapsule.mjs:31-33), 대부분의 accessor는 triggerUpdate:true라
// 세터 호출 = 그 레이어 update() 전체 실행이다. 인라인 화살표 함수로 두면
// 리렌더 1회마다 폴리곤·호·포인트·파티클이 통째로 다시 만들어졌다.
//
// htmlElement은 특히 치명적이었다 — three-globe가 이 prop이 바뀌면
// dataMapper를 통째로 비운다(three-globe.mjs:3781). 줌 한 번에 국가 라벨
// DOM 172개가 전멸했다 재생성되던 것이 이것 때문이다.
// ────────────────────────────────────────────────────────────────────────────

const polygonAltitude = () => GLOBE_CONFIG.polygons.altitude;
const polygonCapColor = () => GLOBE_CONFIG.polygons.color;
const polygonSideColor = () => GLOBE_CONFIG.polygons.sideColor;
const polygonStrokeColor = () => GLOBE_CONFIG.polygons.strokeColor;

const pointLat = (d: object) => (d as DisasterEvent).lat;
const pointLng = (d: object) => (d as DisasterEvent).lng;
const pointRadius = (d: object) => {
  const e = d as DisasterEvent;
  return GLOBE_CONFIG.disasters.baseRadius * GLOBE_CONFIG.disasters.alertScale[e.alert];
};
const pointColor = (d: object) => GLOBE_CONFIG.disasters.colors[(d as DisasterEvent).type];

const particlesList = (d: object) => (d as ParticleSet).list;
const particleLat = (d: object) => (d as { lat: number }).lat;
const particleLng = (d: object) => (d as { lng: number }).lng;
const particleAltitude = (d: object) => (d as { alt: number }).alt;
const particlesSize = (d: object) => (d as ParticleSet).size;
const particlesColor = (d: object) => (d as ParticleSet).color;

/**
 * 별·도시 파티클의 툴팁 — 빈 문자열.
 *
 * 반드시 "함수"여야 한다. 기본값은 문자열 'name'인데, globe.gl은 그것을
 * accessorFn에 넘겨 `datum['name']`을 읽는다. 그런데 파티클 레이어는 툴팁에
 * 개별 입자가 아니라 세트를 넘겨 주기 때문에 인덱싱 결과가 undefined가 되고,
 * `undefined['name']`에서 TypeError가 난다.
 * 그 예외가 globe.gl의 렌더 틱 안에서 던져지므로 애니메이션 루프가 통째로 죽는다
 * — "지구본을 돌리다가 갑자기 멈춘다"의 원인이 이것이었다.
 * 함수를 주면 accessorFn이 그대로 호출하므로 undefined를 만져도 안전하다.
 */
const particleLabel = () => "";

/** 라벨 고도. 페이드가 같은 값으로 화면 좌표를 계산해야 해서 상수로 뽑았다. */
const LABEL_ALTITUDE = 0.02;

type LabelDatum = { name: string; code: string; lat: number; lng: number; hasContent: boolean };

const htmlLat = (d: object) => (d as LabelDatum).lat;
const htmlLng = (d: object) => (d as LabelDatum).lng;
const htmlAltitude = () => LABEL_ALTITUDE;

/**
 * 라벨 요소 → 지리 좌표.
 * 페이드가 화면 좌표를 다시 계산할 때 쓴다. modifier는 (el, isVisible)만 받으므로
 * 어느 국가인지 되찾을 방법이 이것뿐이다.
 */
const labelCoords = new WeakMap<HTMLElement, { lat: number; lng: number }>();

const htmlElement = (d: object) => {
  const l = d as LabelDatum;
  const el = document.createElement("div");
  el.textContent = l.name;
  el.style.cssText = `
    color: rgba(255,255,255,${l.hasContent ? 0.95 : 0.66});
    font-size: var(--globe-label-size, 12px);
    font-weight: ${l.hasContent ? 600 : 400};
    text-shadow: 0 1px 4px rgba(0,0,0,0.9);
    pointer-events: none;
    white-space: nowrap;
    transition: font-size 0.3s ease;
  `;
  labelCoords.set(el, { lat: l.lat, lng: l.lng });
  return el;
};

export function GlobeIsland({
  countries,
  activeCodes,
  names,
  locale,
  hint,
  className,
  focusCode = null,
  initialCode = null,
  onCountryClick,
  cities = [],
  disasters = [],
  wirePairs = [],
}: {
  countries: CountryFeature[];
  activeCodes: Set<string>;
  /** 로케일별 국가 이름 (ISO2 → 이름). 없으면 지도 자료의 영어 이름을 쓴다. */
  names?: ReadonlyMap<string, string>;
  locale: string;
  hint: string;
  className?: string;
  /** 카메라를 이 국가로 이동시킨다 (ISO2). null이면 이동하지 않는다. */
  focusCode?: string | null;
  /** 첫 진입 시 중앙에 놓을 국가 (ISO2). 방문자 국가 추정값 — 한 번만 적용된다. */
  initialCode?: string | null;
  /** 폴리곤 클릭 — 상위에서 패널을 띄운다. 없으면 상세 페이지로 이동한다. */
  onCountryClick?: (code: string) => void;
  cities?: City[];
  /** 진행 중 재난 이벤트 (GDACS) */
  disasters?: DisasterEvent[];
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
  // Globe는 동적 import라 첫 렌더에 globeRef가 비어 있다. 크기 변화에 기대면
  // 효과가 ref 없이 한 번 돌고 끝나므로, globe.gl이 알려주는 준비 완료 시점을 쓴다.
  const [globeReady, setGlobeReady] = useState(false);

  // 가장자리 페이드는 매 프레임 도는데 리렌더를 일으키면 안 된다.
  // 필요한 값(크기·줌·fov)은 state와 별도로 ref에도 담아 두고 modifier는 ref만 읽는다.
  const sizeRef = useRef({ width: 0, height: 0 });
  const altitudeRef = useRef(2.5);
  const fovRef = useRef(50);

  // 컨테이너 크기 추적 (반응형)
  useEffect(() => {
    const el = containerRef.current;
    if (!el) return;
    const update = () => {
      const rect = el.getBoundingClientRect();
      sizeRef.current = { width: rect.width, height: rect.height };
      // 값이 같으면 이전 객체를 그대로 둔다. 매번 새 객체를 넣으면 크기가 그대로여도
      // 리렌더가 일어나고, 그 리렌더가 globe.gl 레이어를 통째로 다시 만든다.
      setSize((prev) =>
        prev.width === rect.width && prev.height === rect.height
          ? prev
          : { width: rect.width, height: rect.height }
      );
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
    // 모바일은 픽셀 수와 VRAM 압박이 커서 1x를 상한으로 둔다. 데스크톱만
    // 중앙 설정의 1.5x까지 허용해 국가 경계와 라벨의 선명도를 보존한다.
    const isMobile = window.matchMedia("(max-width: 767px)").matches;
    const dpr = Math.min(isMobile ? 1 : GLOBE_CONFIG.dprCap, window.devicePixelRatio);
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
  }, [globeReady, size.width, size.height]);

  // 실시간 태양·달 — 현재 시각의 태양직하점/달 지하점을 방향 벡터로 바꿔 넣는다.
  // 낮/밤 경계선이 실제 시간대와 함께 지구를 돌고, 달은 궤도 위치와 위상을 함께 따른다.
  useEffect(() => {
    const globe = globeRef.current;
    if (!globe || size.width === 0) return;

    const camFov = (globe.camera() as { fov?: number }).fov;
    if (camFov) fovRef.current = camFov;

    const moon = GLOBE_CONFIG.moon.enabled ? createMoon(GLOBE_CONFIG.moon) : null;
    if (moon) globe.scene().add(moon.mesh);

    const apply = () => {
      const now = new Date();
      const sunDir = toDirection(sunSubPoint(now));
      if (GLOBE_CONFIG.dayNight.enabled) {
        getGlobeMaterial()?.setSunDirection(sunDir);
      }
      if (moon) {
        moon.setPosition(toDirection(moonSubPoint(now)));
        moon.setSunDirection(sunDir);
      }
    };
    apply();

    const id = setInterval(apply, GLOBE_CONFIG.dayNight.updateIntervalMs);
    // 탭이 백그라운드에 있는 동안 멈춘 시간을 복귀 시 즉시 따라잡는다
    const onVisible = () => !document.hidden && apply();
    document.addEventListener("visibilitychange", onVisible);

    return () => {
      clearInterval(id);
      document.removeEventListener("visibilitychange", onVisible);
      if (moon) {
        globe.scene().remove(moon.mesh);
        moon.dispose();
      }
    };
  }, [globeReady, size.width]);

  // 도시 표시점 — 줌과 무관하게 같은 화면 크기로 그린다 (./city-points.ts)
  useEffect(() => {
    const globe = globeRef.current;
    if (!globe || !globeReady || !GLOBE_CONFIG.cities.enabled || cities.length === 0) return;

    const layer = createCityPoints(cities, GLOBE_CONFIG.cities);
    const scene = globe.scene();
    scene.add(layer.group);
    return () => {
      scene.remove(layer.group);
      layer.dispose();
    };
  }, [globeReady, cities]);

  // 행정구역 경계 — 확대했을 때만 필요하므로 그때 한 번만 받아 온다.
  // onZoom은 매 프레임 발화하므로 리렌더를 만들면 안 된다. 전부 ref로만 다룬다.
  const adminRef = useRef<{ onAltitude: (alt: number) => void } | null>(null);
  useEffect(() => {
    const globe = globeRef.current;
    if (!globe || !globeReady || !GLOBE_CONFIG.admin1.enabled) return;

    const A = GLOBE_CONFIG.admin1;
    const scene = globe.scene();
    let layer: ReturnType<typeof createAdminLines> | null = null;
    let requested = false;
    let cancelled = false;

    adminRef.current = {
      onAltitude(alt) {
        if (layer) {
          layer.setAltitude(alt);
          return;
        }
        if (requested || alt > A.loadAtAltitude) return;
        requested = true;
        fetch("/data/admin1.json")
          .then((r) => (r.ok ? r.json() : null))
          .then((lines: number[][] | null) => {
            if (cancelled || !lines) return;
            layer = createAdminLines(lines, A);
            layer.setAltitude(altitudeRef.current);
            scene.add(layer.object);
          })
          .catch(() => {
            // 실패해도 지구본은 그대로 돈다 — 다시 시도할 만한 값이 아니다
          });
      },
    };

    return () => {
      cancelled = true;
      adminRef.current = null;
      if (layer) {
        scene.remove(layer.object);
        layer.dispose();
      }
    };
  }, [globeReady]);

  // 기도 흐름 — 출발 링 → dot 이동 → 도착 펄스를 하나의 packet 수명으로 굴린다.
  // globe.gl의 렌더 루프와 별개로 상태만 갱신한다 (그리기는 globe.gl이 한다).
  useEffect(() => {
    const globe = globeRef.current;
    if (!globe || !globeReady || wirePairs.length === 0) return;

    const flow = createPrayerFlow(
      wirePairs.map((p) => ({
        key: `${p.from}-${p.to}`,
        fromLat: p.fromLat,
        fromLng: p.fromLng,
        toLat: p.toLat,
        toLng: p.toLng,
        events: p.events,
      })),
      WIRE
    );
    const scene = globe.scene();
    scene.add(flow.group);

    let raf = requestAnimationFrame(function tick() {
      flow.update(performance.now());
      raf = requestAnimationFrame(tick);
    });

    return () => {
      cancelAnimationFrame(raf);
      scene.remove(flow.group);
      flow.dispose();
    };
  }, [globeReady, wirePairs]);

  // 자동 회전 — worldmonitor 패턴 참고 (모바일 전용, 드래그 후 60초 재개)
  //
  // deps가 []였을 때는 이 효과가 통째로 죽어 있었다. <Globe>는 size.width > 0일 때만
  // 렌더되는 데다 동적 import라, 마운트 시점의 globeRef.current는 undefined다.
  // 그대로 return하고 다시 실행되지 않아 아래 설정이 하나도 적용된 적이 없었다.
  useEffect(() => {
    const controls = globeRef.current?.controls();
    if (!controls) return;

    const isDesktop = window.matchMedia("(min-width: 768px)").matches;
    const motionQuery = window.matchMedia("(prefers-reduced-motion: reduce)");
    const shouldAutoRotate = () => !isDesktop && !motionQuery.matches && !document.hidden;
    controls.autoRotate = shouldAutoRotate();
    controls.autoRotateSpeed = GLOBE_CONFIG.rotation.autoRotateSpeed;
    controls.enablePan = false;
    controls.enableZoom = true;
    controls.minDistance = GLOBE_CONFIG.rotation.minDistance;
    controls.maxDistance = GLOBE_CONFIG.rotation.maxDistance;
    // damping은 항상 켠다. 놓은 뒤 부드럽게 멎는 감각이 지구본에 어울린다.
    // (zoomSpeed/rotateSpeed는 여기서 정해도 소용없다 — globe.gl이 controls의
    //  change 이벤트마다 고도 기준으로 덮어쓴다. globe.gl.mjs:560-562)
    controls.enableDamping = true;

    let resumeTimer: ReturnType<typeof setTimeout> | null = null;
    const onVisibilityChange = () => {
      if (document.hidden) {
        controls.autoRotate = false;
        return;
      }
      controls.autoRotate = shouldAutoRotate();
    };
    const onMotionChange = () => {
      controls.autoRotate = shouldAutoRotate();
    };
    const pause = () => {
      controls.autoRotate = false;
      if (resumeTimer) clearTimeout(resumeTimer);
      resumeTimer = setTimeout(() => {
        controls.autoRotate = shouldAutoRotate();
      }, 60_000);
    };
    controls.addEventListener("start", pause);
    document.addEventListener("visibilitychange", onVisibilityChange);
    motionQuery.addEventListener("change", onMotionChange);
    return () => {
      controls.removeEventListener("start", pause);
      document.removeEventListener("visibilitychange", onVisibilityChange);
      motionQuery.removeEventListener("change", onMotionChange);
      if (resumeTimer) clearTimeout(resumeTimer);
    };
  }, [globeReady]);

  // 기도 wire — 쌍마다 호(arc) 2개를 겹쳐 놓는다.
  //  · line: 대시 없이 상시 점등 (연결이 계속 보이는 선)
  //  · dot : 같은 경로 위를 흐르는 짧은 대시 = 기도 dot. 이벤트 수만큼 동시에 흐른다.
  //          대시 주기를 1/n로 잡으면 호 위에 dot이 n개 균등 배치된다.
  //
  // 반드시 메모해야 한다. 회전 중에는 onZoom이 매 프레임 발화해 리렌더가 일어나는데,
  // 배열을 새로 만들면 globe.gl이 이를 새 데이터로 보고 호를 전부 파기·재생성한다.
  // 그게 "움직일 때 wire가 사라졌다 다시 그려지는" 현상의 원인이었다.
  // 재난 이벤트 — 비활성 시 빈 배열. 배열 정체성을 유지해야 회전 중 재생성되지 않는다.
  const disasterPoints = useMemo(
    () => (GLOBE_CONFIG.disasters.enabled ? disasters : []),
    [disasters]
  );

  // 별 + 도시 파티클 세트 (도시는 props가 바뀔 때만 다시 만든다)
  // 별만 남는다 — 도시는 화면 픽셀 크기가 필요해 자체 레이어로 뺐다
  const particleSets = STAR_SETS;

  // 초기 궤도 시점에는 국가 라벨을 전부 올리면 서로 겹친다. 상세 콘텐츠가
  // 게시된 국가만 라벨을 노출하고, 나머지는 폴리곤 클릭·국가 목록으로 접근한다.
  // altitude가 바뀔 때마다 배열을 새로 만들면 라벨 DOM이 통째로 재생성되므로 메모한다.
  const labels = useMemo(
    () =>
      countries
        .filter((f) => isoCode(f) !== null)
        .map((f) => {
          const code = isoCode(f)!;
          const name = names?.get(code) ?? f.properties.NAME ?? f.properties.ADMIN ?? code;
          const center = getGeometryCenter(f.geometry);
          return {
            name,
            code,
            lat: center.lat,
            lng: center.lng,
            // 기도 콘텐츠가 있는 국가는 살짝 더 밝게 — 색 하이라이트 없이 위계만 준다
            hasContent: activeCodes.has(code),
          };
        })
        .filter((l) => l.hasContent)
        .filter((l) => l.lat != null && l.lng != null),
    [countries, activeCodes, names]
  );

  // 첫 진입 시 방문자 국가를 화면 중앙에 놓는다.
  //
  // 한 번만 부르면 안 된다. globe.gl은 마운트 직후 자기 초기 시점을 밀어 넣는데,
  // 그 타이밍이 onGlobeReady와 겹쳐 우리 호출이 묻히는 경우가 있다 —
  // 같은 코드로 어떤 새로고침은 한국이, 어떤 새로고침은 (0°,0°)가 나왔다.
  // 그래서 잠깐 동안 몇 번 더 못 박고, 사용자가 지구본을 잡는 순간 즉시 그만둔다.
  const initialApplied = useRef(false);
  useEffect(() => {
    const globe = globeRef.current;
    if (!globe || !globeReady || initialApplied.current || !initialCode) return;

    const target = labels.find((l) => l.code === initialCode.toUpperCase());
    if (!target) return; // 폴리곤이 없는 국가(소국·미승인)면 기본 시점을 유지한다

    initialApplied.current = true;
    // 세로로 긴 화면에서는 지구본이 좌우로 잘리므로 폭에 맞을 때까지 물러난다
    const { width, height } = sizeRef.current;
    const rim = 0.9 * (width / height) * Math.tan(((fovRef.current / 2) * Math.PI) / 180);
    const view = {
      lat: target.lat,
      lng: target.lng,
      altitude: Math.max(
        GLOBE_CONFIG.rotation.initialAltitude,
        Math.sqrt(1 + 1 / (rim * rim)) - 1
      ),
    };
    const controls = globe.controls();

    let timer: ReturnType<typeof setTimeout> | null = null;
    let tries = 0;
    const stop = () => {
      if (timer) clearTimeout(timer);
      timer = null;
      controls?.removeEventListener("start", stop);
    };
    const apply = () => {
      // 전환 없이 즉시 — 같은 값을 여러 번 넣어도 화면이 흔들리지 않는다
      globe.pointOfView(view, 0);
      if (++tries < GLOBE_CONFIG.rotation.initialSettleTries) {
        timer = setTimeout(apply, GLOBE_CONFIG.rotation.initialSettleMs);
      } else {
        stop();
      }
    };
    // 사용자가 지구본을 잡으면 카메라를 뺏지 않는다
    controls?.addEventListener("start", stop);
    apply();

    return stop;
  }, [globeReady, initialCode, labels]);

  // 국가 포커스 — focusCode가 바뀌면 그 국가 중심으로 카메라를 이동시킨다.
  // 좌표는 라벨용으로 이미 계산해 둔 폴리곤 중심을 재사용한다.
  useEffect(() => {
    const globe = globeRef.current;
    if (!globe || !focusCode) return;

    const target = labels.find((l) => l.code === focusCode);
    if (!target) return;

    // altitude를 줄여 살짝 들어간다. 1.4는 국가 하나가 화면을 적당히 채우는 값.
    globe.pointOfView({ lat: target.lat, lng: target.lng, altitude: 1.4 }, 900);
  }, [focusCode, labels]);

  // 가장자리 페이드 — 카메라가 움직일 때마다 라벨 전부에 대해 호출된다.
  // 지구 뒤편 라벨은 숨기고, 앞면 라벨도 화면 중앙에서 멀수록 흐려진다.
  //
  // identity를 고정해야 한다(deps []). 매 렌더 새 함수를 넘기면 globe.gl이
  // 라벨 레이어를 다시 만든다. 그래서 필요한 값은 전부 ref에서 읽는다.
  const htmlElementVisibilityModifier = useCallback((el: HTMLElement, isVisible: boolean) => {
    if (!isVisible) {
      el.style.opacity = "0";
      return;
    }
    const globe = globeRef.current;
    const coords = labelCoords.get(el);
    if (!globe || !coords) {
      el.style.opacity = "1";
      return;
    }

    // 카메라가 멈춘 첫 화면에서는 globe.gl의 isVisible이 갱신되기 전 값(true)으로 남아
    // 지구 반대편 이름이 앞면에 비쳤다. 앞면인지 시점에서 직접 판단한다.
    const pov = globe.pointOfView();
    const rad = Math.PI / 180;
    const facing =
      Math.sin(pov.lat * rad) * Math.sin(coords.lat * rad) +
      Math.cos(pov.lat * rad) *
        Math.cos(coords.lat * rad) *
        Math.cos((pov.lng - coords.lng) * rad);
    if (facing < 1 / (1 + pov.altitude)) {
      el.style.opacity = "0";
      return;
    }

    // 지구본이 화면에서 차지하는 반경(px). 컨테이너 크기로 대신하면 지구본보다
    // 항상 커서 "중앙 80%"가 성립하지 않는다.
    //
    // 카메라는 중심에서 (1+altitude)×R 거리에 있다. 구의 겉보기 반각 θ는
    // sinθ = R/dist이고, 원근 투영에서 화면 반경은 tanθ에 비례한다.
    // sinθ를 그대로 쓰면(정사영 근사) 반경이 4~5% 작게 나와 페이드가 그만큼
    // 일찍 시작한다 — 실측에서 실제 림이 r=1.066에 찍혔다.
    const { width, height } = sizeRef.current;
    const sinTheta = 1 / (1 + altitudeRef.current);
    const tanTheta = sinTheta / Math.sqrt(1 - sinTheta * sinTheta);
    const halfHeightTan = Math.tan(((fovRef.current / 2) * Math.PI) / 180);
    const globeRadiusPx = ((height / 2) * tanTheta) / (halfHeightTan || 1);

    // 화면 좌표는 globe.gl에 직접 묻는다. 예전에는 CSS2DRenderer가 써 둔 transform
    // 문자열을 파싱했는데, 그 값은 (a) 직전 프레임 것이라 빠른 드래그에서 한 박자 늦고
    // (b) 갓 만들어진 요소에는 아예 비어 있었다. (b) 때문에 새 라벨은 opacity 1로
    // 시작했고, 카메라가 멈춰 있으면 modifier가 다시 불리지 않아 그대로 굳었다 —
    // 로드 직후 페이드가 전혀 걸리지 않던 원인이다.
    const { x, y } = globe.getScreenCoords(coords.lat, coords.lng, LABEL_ALTITUDE);
    const r = Math.hypot(x - width / 2, y - height / 2) / (globeRadiusPx || 1);

    // fadeStart 안쪽은 1, fadeEnd 바깥은 0, 사이는 부드럽게
    const { fadeStart, fadeEnd, blur, maxBlurPx } = GLOBE_CONFIG.labels;
    const t = 1 - Math.min(1, Math.max(0, (r - fadeStart) / (fadeEnd - fadeStart)));
    const eased = t * t * (3 - 2 * t); // smoothstep

    el.style.opacity = String(eased);
    // 완전히 보이거나(1) 완전히 사라진(0) 라벨에는 블러를 걸지 않는다 —
    // 안 보이는 요소에 필터를 두면 합성 레이어만 늘어난다.
    // 블러 값은 0.5px 계단으로 끊는다. 매 프레임 연속으로 바뀌면 브라우저가
    // 합성 레이어를 계속 새로 만들어 p95가 크게 나빠진다.
    if (blur && eased > 0 && eased < 1) {
      const px = Math.round((1 - eased) * maxBlurPx * 2) / 2;
      const next = px > 0 ? `blur(${px}px)` : "";
      if (el.style.filter !== next) el.style.filter = next;
    } else if (el.style.filter) {
      el.style.filter = "";
    }
  }, []);

  // 라벨이 새로 만들어진 직후에는 화면 좌표를 계산할 globeRef가 아직 비어 있을 수 있다
  // (react-kapsule이 ref를 넘겨주기 전에 데이터를 digest한다). 카메라가 멈춰 있으면
  // modifier가 다시 불리지 않아 그 상태로 굳으므로 한 번만 재계산을 밀어 넣는다.
  //
  // 반드시 다음 프레임으로 미뤄야 한다. 커밋 중에 곧바로 dispatch하면 globe.gl 핸들러가
  // onZoom → setAltitude를 동기로 호출하면서 렌더가 재진입해 페이지가 멈춘다.
  useEffect(() => {
    const id = requestAnimationFrame(() => {
      globeRef.current?.controls()?.dispatchEvent({ type: "change" });
    });
    return () => cancelAnimationFrame(id);
  }, [globeReady, labels]);

  const polygonLabel = useCallback(
    (d: object) => {
      const feature = d as CountryFeature;
      const { NAME, ADMIN } = feature.properties;
      return `<b>${names?.get(isoCode(feature) ?? "") ?? NAME ?? ADMIN ?? ""}</b>`;
    },
    [names]
  );

  const onGlobeReady = useCallback(() => setGlobeReady(true), []);

  const onZoom = useCallback((pov: { altitude: number }) => {
    // ref는 매 프레임 갱신한다 — 페이드가 정확한 줌 레벨로 반경을 계산해야 한다.
    altitudeRef.current = pov.altitude;
    // 행정구역 경계는 줌에 따라 나타났다 사라진다 (필요해지면 그때 파일을 받는다)
    adminRef.current?.onAltitude(pov.altitude);
    // state는 라벨 글자 크기에만 쓴다. 회전 중에도 onZoom이 매 프레임 발화하므로
    // 그대로 넣으면 부동소수 흔들림만으로 리렌더가 계속 일어난다.
    // 글자 크기가 눈에 띄게 달라질 만큼(1% 이상) 변했을 때만 갱신한다.
    setAltitude((prev) =>
      Math.abs(pov.altitude - prev) / prev > 0.01 ? pov.altitude : prev
    );
  }, []);

  const onPolygonClick = useCallback(
    (d: object) => {
      const code = isoCode(d as CountryFeature);
      if (!code) return;
      if (onCountryClick) onCountryClick(code);
      else router.push(`/${locale}/world/${code.toLowerCase()}`);
    },
    [onCountryClick, router, locale]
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
      // isolate — CSS2DRenderer가 라벨마다 z-index(관측값 172)를 매기는 탓에
      // 페이지 오버레이(z-50 모달)를 뚫고 올라온다. 독립 스택 컨텍스트로 가둔다.
      className={`isolate ${className ?? ""}`}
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
          globeMaterial={getGlobeMaterial()}
          polygonsData={countries}
          // 국가별 색 구분 없음 — 하이라이트는 도시 레이어가 대신한다
          polygonAltitude={polygonAltitude}
          polygonCapColor={polygonCapColor}
          polygonSideColor={polygonSideColor}
          polygonStrokeColor={polygonStrokeColor}
          polygonLabel={polygonLabel}
          onPolygonClick={onPolygonClick}
          // 재난 이벤트 — 종류별 색, 경보등급별 크기.
          // pointsMerge로 전부 한 지오메트리에 합친다. 개별 메시로 두면 100개 = draw call 100개로
          // p50이 16.7 → 24.1ms까지 나빠졌다 (이 스택의 병목은 fill이 아니라 draw call 수).
          // 대가는 개별 툴팁·클릭 상실.
          pointsMerge
          pointResolution={6}
          pointsData={disasterPoints}
          pointLat={pointLat}
          pointLng={pointLng}
          pointAltitude={GLOBE_CONFIG.disasters.altitude}
          pointRadius={pointRadius}
          pointColor={pointColor}
          // 별·부유 입자 + 도시 (같은 파티클 레이어, 세트별 색·크기)
          particlesData={particleSets}
          particlesList={particlesList}
          particleLat={particleLat}
          particleLng={particleLng}
          particleAltitude={particleAltitude}
          particlesSize={particlesSize}
          particlesSizeAttenuation
          particlesColor={particlesColor}
          particleLabel={particleLabel}
          // 국가 이름 라벨 — HTML 요소 레이어 (React 19 호환)
          htmlElementsData={labels}
          htmlLat={htmlLat}
          htmlLng={htmlLng}
          htmlAltitude={htmlAltitude}
          htmlElement={htmlElement}
          htmlElementVisibilityModifier={htmlElementVisibilityModifier}
          htmlTransitionDuration={300}
          onGlobeReady={onGlobeReady}
          onZoom={onZoom}
          rendererConfig={{ antialias: true, alpha: true }}
        />
      )}

      {/* 오버레이 헤더 */}
      <div className="pointer-events-none absolute inset-x-0 top-0 flex flex-col items-center gap-1 p-4 text-center">
        <p className="mt-1 text-xs text-white/70">{hint}</p>
      </div>
    </section>
  );
}
