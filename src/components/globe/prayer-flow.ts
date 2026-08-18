// prayer-flow — 기도의 시작 → 이동 → 도착을 하나의 인과로 잇는 레이어.
//
// 왜 직접 그리나:
//  1. globe.gl의 호는 dash 애니메이션으로 dot을 흉내 낸다. "지금 출발/도착했다"는 신호가
//     없어서 출발 링·dot·도착 펄스가 각자 주기로 돌았고 영원히 어긋났다.
//  2. 서울에서 150갈래가 그대로 뻗으면 출발점이 흰 별처럼 터져 지도를 덮는다.
//     방향이 비슷한 선을 한 줄기로 모으려면(번들링) 경로를 직접 만들어야 한다.
//  3. 선 150개 = 튜브 메시 150개 = 드로우콜 150개. 한 지오메트리로 합치면 1개다.
//
// packet 수명 (기도 1건 = packet 1개)
//   [0, charge)                출발지에서 링이 밖→안으로 수렴하며 밝아진다 (WR-04)
//   charge                     링이 닫히는 순간 dot이 출발한다 (WR-02)
//   [charge, charge+travel)    dot이 묶인 경로를 따라 이동
//   charge+travel              도착 — 그 순간 펄스 링이 퍼지기 시작한다 (WR-05)
//   [.., +pulse)               펄스가 퍼지며 사라진다
import {
  AdditiveBlending,
  BufferAttribute,
  BufferGeometry,
  CanvasTexture,
  Color,
  CubicBezierCurve3,
  DoubleSide,
  Group,
  LineBasicMaterial,
  LineSegments,
  Mesh,
  MeshBasicMaterial,
  Points,
  PointsMaterial,
  Quaternion,
  RingGeometry,
  Vector3,
} from "three";

const GLOBE_RADIUS = 100; // three-globe 고정값
const DEG = Math.PI / 180;

export interface FlowWire {
  key: string;
  fromLat: number;
  fromLng: number;
  toLat: number;
  toLng: number;
  /** 이 선으로 흐른 실시간 기도 건수 */
  events: number;
}

export interface FlowConfig {
  /** 호 높이 = min + (max-min)·(중심각/180도)^curve */
  altitude: { min: number; max: number; curve: number };
  /** 방향별 묶음 — 출발점에서 여러 선을 한 줄기로 모은다 */
  bundle: { sectors: number; trunk: number; branch: number; segments: number };
  line: { color: string; fadeFrom: number; hyperGain: number };
  dot: { color: string; diameterDeg: number; speedDegPerSec: number };
  volume: { maxDots: number; hyperThreshold: number };
  ring: { altitude: number; thickness: number };
  sourceRing: { color: string; maxRadiusDeg: number; durationMs: number };
  targetRing: { color: string; maxRadiusDeg: number; durationMs: number };
  /** 링 오브젝트 풀 크기. 동시에 살아 있는 링이 이보다 많으면 오래된 것부터 자리를 내준다. */
  ringPool: number;
  /** 동시에 날아다니는 dot 상한 (전체 합계) */
  maxDots: number;
}

/** three-globe polar2Cartesian과 같은 규약 */
function toVec(lat: number, lng: number, alt = 0): Vector3 {
  const phi = (90 - lat) * DEG;
  const theta = (90 - lng) * DEG;
  const r = GLOBE_RADIUS * (1 + alt);
  const s = Math.sin(phi);
  return new Vector3(r * s * Math.cos(theta), r * Math.cos(phi), r * s * Math.sin(theta));
}

/** 두 지점 사이 중심각(라디안) */
function centralAngle(lat1: number, lng1: number, lat2: number, lng2: number): number {
  const c =
    Math.sin(lat1 * DEG) * Math.sin(lat2 * DEG) +
    Math.cos(lat1 * DEG) * Math.cos(lat2 * DEG) * Math.cos((lng2 - lng1) * DEG);
  return Math.acos(Math.min(1, Math.max(-1, c)));
}

/** 출발점에서 목적지로 향하는 초기 방위각(0~2π). 묶음 갈래를 나누는 기준. */
function initialBearing(lat1: number, lng1: number, lat2: number, lng2: number): number {
  const p1 = lat1 * DEG;
  const p2 = lat2 * DEG;
  const dl = (lng2 - lng1) * DEG;
  const y = Math.sin(dl) * Math.cos(p2);
  const x = Math.cos(p1) * Math.sin(p2) - Math.sin(p1) * Math.cos(p2) * Math.cos(dl);
  return (Math.atan2(y, x) + Math.PI * 2) % (Math.PI * 2);
}

/** 대권 위 t 지점 (구면 선형 보간) */
function slerpUnit(a: Vector3, b: Vector3, t: number): Vector3 {
  const omega = a.angleTo(b);
  if (omega < 1e-9) return a.clone();
  const s = Math.sin(omega);
  return a
    .clone()
    .multiplyScalar(Math.sin((1 - t) * omega) / s)
    .addScaledVector(b, Math.sin(t * omega) / s);
}

/**
 * 호 높이. 거리에 지수를 태운다 — 중심각에 선형이면 가까운 곳과 먼 곳의 차이가
 * 압축돼 전부 밋밋해 보인다.
 */
export function arcAltitudeFor(
  omegaRad: number,
  cfg: { min: number; max: number; curve: number }
): number {
  const t = Math.min(1, omegaRad / Math.PI);
  return cfg.min + (cfg.max - cfg.min) * Math.pow(t, cfg.curve);
}

/** 부드러운 계단 */
function smoothstep(x: number): number {
  const t = Math.min(1, Math.max(0, x));
  return t * t * (3 - 2 * t);
}

/** dot을 사각형이 아니라 둥근 빛으로 보이게 하는 스프라이트 */
function makeDotTexture(): CanvasTexture {
  const size = 64;
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const ctx = c.getContext("2d")!;
  const g = ctx.createRadialGradient(size / 2, size / 2, 0, size / 2, size / 2, size / 2);
  // 코어를 넓게 잡는다 — 부드럽게만 만들면 몇 픽셀짜리 점에서는 코어가 남지 않는다
  g.addColorStop(0, "rgba(255,255,255,1)");
  g.addColorStop(0.42, "rgba(255,255,255,1)");
  g.addColorStop(0.62, "rgba(255,255,255,0.55)");
  g.addColorStop(1, "rgba(255,255,255,0)");
  ctx.fillStyle = g;
  ctx.fillRect(0, 0, size, size);
  return new CanvasTexture(c);
}

/**
 * 지표면에 접하는 고리. +Z가 바깥을 향하도록 눕혀 둔다.
 *
 * 선(Line)이 아니라 면(RingGeometry)이다 — WebGL은 선 굵기를 지원하지 않아
 * LineBasicMaterial.linewidth가 어느 플랫폼에서나 1px로 무시된다.
 * 1px 링은 지구본 위에서 사실상 보이지 않았다.
 */
function makeRing(segments: number, thickness: number): Mesh {
  const geom = new RingGeometry(Math.max(0, 1 - thickness), 1, segments);
  const mat = new MeshBasicMaterial({
    transparent: true,
    depthWrite: false,
    side: DoubleSide,
    blending: AdditiveBlending,
  });
  const mesh = new Mesh(geom, mat);
  mesh.visible = false;
  mesh.frustumCulled = false;
  return mesh;
}

interface Track {
  curve: CubicBezierCurve3;
  fromPos: Vector3;
  fromNormal: Vector3;
  toPos: Vector3;
  toNormal: Vector3;
  travelMs: number;
  spawnMs: number;
  hyper: boolean;
  nextSpawn: number;
}

interface Packet {
  track: Track;
  born: number;
}

/**
 * 방향이 비슷한 선끼리 묶어 곡선을 만든다.
 *
 * 핵심은 제어점 C1을 **묶음 안에서 공유**하는 것이다. 그러면 같은 갈래의 선들이
 * 출발점을 같은 방향으로 떠나 한동안 붙어 가다가(줄기), 목적지 근처에서 갈라진다.
 * 서울에서 150갈래가 제각각 뻗어 별처럼 터지던 것이 8갈래 줄기로 정리된다.
 */
function buildTracks(wires: FlowWire[], cfg: FlowConfig): Track[] {
  if (wires.length === 0) return [];

  // 출발점 + 방위 갈래로 묶는다
  const groups = new Map<string, { sector: number; members: FlowWire[] }>();
  for (const w of wires) {
    const bearing = initialBearing(w.fromLat, w.fromLng, w.toLat, w.toLng);
    const sector = Math.floor((bearing / (Math.PI * 2)) * cfg.bundle.sectors);
    const key = `${w.fromLat.toFixed(3)},${w.fromLng.toFixed(3)}#${sector}`;
    const g = groups.get(key) ?? { sector, members: [] };
    g.members.push(w);
    groups.set(key, g);
  }

  const tracks: Track[] = [];
  for (const { sector, members } of groups.values()) {
    // 줄기가 모이는 깊이를 갈래마다 어긋나게 둔다. 전부 같은 거리에서 모이면
    // 그 지점에 선 수십 개가 포개져 흰 덩어리로 타버린다 (실제로 그랬다).
    const trunkT = cfg.bundle.trunk * (0.8 + 0.45 * ((sector % cfg.bundle.sectors) / cfg.bundle.sectors));
    // 갈래의 평균 방향 — 줄기가 향할 곳
    const mean = new Vector3();
    let maxOmega = 0;
    for (const w of members) {
      mean.add(toVec(w.toLat, w.toLng).normalize());
      maxOmega = Math.max(maxOmega, centralAngle(w.fromLat, w.fromLng, w.toLat, w.toLng));
    }
    mean.normalize();

    const first = members[0];
    const u0 = toVec(first.fromLat, first.fromLng).normalize();
    const p0 = toVec(first.fromLat, first.fromLng);
    // 줄기 높이는 갈래에서 가장 먼 목적지 기준 — 줄기가 가지보다 낮으면 꺾여 보인다
    const trunkAlt = arcAltitudeFor(maxOmega, cfg.altitude) * 1.4;
    for (const w of members) {
      const omega = centralAngle(w.fromLat, w.fromLng, w.toLat, w.toLng);
      const alt = arcAltitudeFor(omega, cfg.altitude);
      const u1 = toVec(w.toLat, w.toLng).normalize();
      const p3 = toVec(w.toLat, w.toLng);

      // 갈래 평균과 얼마나 정렬돼 있는지. 한 갈래 안에서도 목적지가 크게 벌어지면
      // 공유 제어점이 반대편을 가리켜 선이 고리처럼 말린다. 정렬된 것만 세게 묶고,
      // 어긋난 것은 제 갈 길로 보낸다.
      const align = Math.max(0, Math.min(1, u1.dot(mean)));
      const pull = align * align;
      const aim = slerpUnit(u1, mean, pull);

      // 줄기: 정렬된 선끼리는 사실상 같은 제어점을 공유한다
      const trunkPt = slerpUnit(u0, aim, trunkT).multiplyScalar(
        GLOBE_RADIUS * (1 + trunkAlt)
      );
      // 가지 제어점은 줄기 방향에서 목적지 쪽으로 빠져나간다
      const branch = slerpUnit(aim, u1, cfg.bundle.branch).multiplyScalar(
        GLOBE_RADIUS * (1 + alt * 1.4)
      );

      const arcDeg = omega / DEG;
      // 속도를 고정하고 이동 시간을 호 길이에서 낸다 — 짧은 선의 dot이 빨라 보이면 안 된다
      const travelMs = (arcDeg / cfg.dot.speedDegPerSec) * 1000;
      // 기도 1건 = dot 1개. 동시에 이만큼 날고 있으려면 travel/flow 간격으로 띄운다.
      const flow = Math.max(1, Math.min(cfg.volume.maxDots, Math.round(w.events)));

      tracks.push({
        curve: new CubicBezierCurve3(p0, trunkPt, branch, p3),
        fromPos: p0,
        fromNormal: u0,
        toPos: p3,
        toNormal: u1,
        travelMs,
        spawnMs: travelMs / flow,
        hyper: w.events > cfg.volume.hyperThreshold,
        nextSpawn: 0,
      });
    }
  }
  return tracks;
}

/** 묶인 경로 전체를 한 지오메트리에 담는다 (드로우콜 1개) */
function buildLines(tracks: Track[], cfg: FlowConfig): LineSegments {
  const seg = cfg.bundle.segments;
  const base = new Color(cfg.line.color);
  const positions: number[] = [];
  const colors: number[] = [];
  const p = new Vector3();
  const q = new Vector3();

  for (const t of tracks) {
    const gain = t.hyper ? cfg.line.hyperGain : 1;
    for (let i = 0; i < seg; i++) {
      const t0 = i / seg;
      const t1 = (i + 1) / seg;
      t.curve.getPoint(t0, p);
      t.curve.getPoint(t1, q);
      positions.push(p.x, p.y, p.z, q.x, q.y, q.z);
      // 출발부는 어둡게 — 가산 합성이라 어두우면 사실상 투명하다.
      // 줄기에 선이 여러 개 겹치면 합쳐져서 저절로 밝아진다.
      for (const tt of [t0, t1]) {
        const k = (cfg.line.fadeFrom + (1 - cfg.line.fadeFrom) * tt) * gain;
        colors.push(base.r * k, base.g * k, base.b * k);
      }
    }
  }

  const geom = new BufferGeometry();
  geom.setAttribute("position", new BufferAttribute(new Float32Array(positions), 3));
  geom.setAttribute("color", new BufferAttribute(new Float32Array(colors), 3));
  const mat = new LineBasicMaterial({
    vertexColors: true,
    transparent: true,
    depthWrite: false,
    blending: AdditiveBlending,
  });
  const lines = new LineSegments(geom, mat);
  lines.frustumCulled = false;
  return lines;
}

export function createPrayerFlow(wires: FlowWire[], cfg: FlowConfig) {
  const group = new Group();
  group.frustumCulled = false;

  const tracks = buildTracks(wires, cfg);

  // ── 묶인 경로 (드로우콜 1개) ──
  const lines = buildLines(tracks, cfg);
  group.add(lines);

  // ── dot: 전부 한 지오메트리에 담는다 (드로우콜 1개) ──
  const dotCap = cfg.maxDots;
  const dotPositions = new Float32Array(dotCap * 3);
  const dotGeom = new BufferGeometry();
  dotGeom.setAttribute("position", new BufferAttribute(dotPositions, 3));
  dotGeom.setDrawRange(0, 0);
  const dotTexture = makeDotTexture();
  const dotMat = new PointsMaterial({
    size: GLOBE_RADIUS * Math.sin(cfg.dot.diameterDeg * DEG) * 2,
    color: new Color(cfg.dot.color),
    map: dotTexture,
    transparent: true,
    depthWrite: false,
    sizeAttenuation: true,
    blending: AdditiveBlending,
  });
  const dots = new Points(dotGeom, dotMat);
  dots.frustumCulled = false;
  group.add(dots);

  // ── 링 풀 ──
  const rings = Array.from({ length: cfg.ringPool }, () => makeRing(64, cfg.ring.thickness));
  rings.forEach((r) => group.add(r));
  const srcColor = new Color(cfg.sourceRing.color);
  const dstColor = new Color(cfg.targetRing.color);

  const charge = cfg.sourceRing.durationMs;
  const pulse = cfg.targetRing.durationMs;
  const srcMaxR = GLOBE_RADIUS * Math.sin(cfg.sourceRing.maxRadiusDeg * DEG);
  const dstMaxR = GLOBE_RADIUS * Math.sin(cfg.targetRing.maxRadiusDeg * DEG);
  // 링을 지표면에 딱 붙이면 국가 폴리곤·도시·재난 마커 아래로 파묻힌다
  const ringLift = 1 + cfg.ring.altitude;

  let packets: Packet[] = [];
  let started = -1;
  const scratch = new Vector3();
  const quat = new Quaternion();
  const OUT = new Vector3(0, 0, 1);

  function placeRing(
    ring: Mesh,
    normal: Vector3,
    radius: number,
    color: Color,
    opacity: number
  ) {
    ring.visible = opacity > 0.01 && radius > 0.001;
    if (!ring.visible) return;
    ring.position.copy(normal).multiplyScalar(GLOBE_RADIUS * ringLift);
    quat.setFromUnitVectors(OUT, normal);
    ring.quaternion.copy(quat);
    ring.scale.setScalar(radius);
    const mat = ring.material as MeshBasicMaterial;
    mat.color.copy(color);
    mat.opacity = opacity;
  }

  /** now = performance.now() */
  function update(now: number) {
    if (started < 0) {
      started = now;
      // 첫 프레임에 전부 몰려 나가지 않도록 선마다 위상을 흩어 둔다
      tracks.forEach((t, i) => {
        t.nextSpawn = now + (i / Math.max(1, tracks.length)) * t.spawnMs;
      });
    }

    for (const t of tracks) {
      // 탭이 오래 백그라운드였다면 밀린 만큼 몰아서 내보내지 않고 위상만 맞춘다
      if (now - t.nextSpawn > t.spawnMs * 4) t.nextSpawn = now;
      while (t.nextSpawn <= now && packets.length < dotCap) {
        packets.push({ track: t, born: t.nextSpawn });
        t.nextSpawn += t.spawnMs;
      }
    }

    let dotCount = 0;
    let ringCount = 0;
    const alive: Packet[] = [];

    for (const p of packets) {
      const age = now - p.born;
      const t = p.track;
      const life = charge + t.travelMs + pulse;
      if (age >= life) continue;
      alive.push(p);

      if (age < charge) {
        // 출발 준비 — 링이 밖에서 안으로 모이며 밝아진다
        if (ringCount < rings.length) {
          const k = age / charge;
          placeRing(rings[ringCount++], t.fromNormal, srcMaxR * (1 - k), srcColor, smoothstep(k));
        }
      } else if (age < charge + t.travelMs) {
        // 이동 — 묶인 경로 위 위치
        const k = (age - charge) / t.travelMs;
        if (dotCount < dotCap) {
          t.curve.getPoint(k, scratch);
          dotPositions[dotCount * 3] = scratch.x;
          dotPositions[dotCount * 3 + 1] = scratch.y;
          dotPositions[dotCount * 3 + 2] = scratch.z;
          dotCount++;
        }
      } else {
        // 도착 — 펄스가 퍼지며 사라진다
        if (ringCount < rings.length) {
          const k = (age - charge - t.travelMs) / pulse;
          placeRing(rings[ringCount++], t.toNormal, dstMaxR * k, dstColor, 1 - smoothstep(k));
        }
      }
    }

    packets = alive;
    dotGeom.setDrawRange(0, dotCount);
    dotGeom.attributes.position.needsUpdate = true;
    for (let i = ringCount; i < rings.length; i++) rings[i].visible = false;
  }

  function dispose() {
    lines.geometry.dispose();
    (lines.material as LineBasicMaterial).dispose();
    dotGeom.dispose();
    dotMat.dispose();
    dotTexture.dispose();
    for (const r of rings) {
      r.geometry.dispose();
      (r.material as MeshBasicMaterial).dispose();
    }
  }

  return { group, update, dispose };
}
