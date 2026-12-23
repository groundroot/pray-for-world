// admin-lines — 행정구역(시도/주) 경계선 레이어 (GL-12)
//
// 확대했을 때 국가 안쪽이 비어 보이지 않도록 구역 경계를 그린다.
//
// 설계상 지켜야 하는 것 두 가지:
//  1. **드로우콜 1개.** 원본은 구역 4,596개다. three-globe의 폴리곤 레이어에 그대로 넣으면
//     feature마다 메시가 생겨 드로우콜이 4,596개가 된다. 선 전부를 한 지오메트리에 합친다.
//  2. **줌에 따라 켜고 끈다.** 지구 전체가 보이는 상태에서 구역선까지 그리면 지도가
//     선으로 뒤덮인다. 멀면 완전히 숨기고 가까울수록 진해진다.
//
// 데이터는 scripts/build-admin1.mjs가 만든 평평한 좌표 배열이다:
//   [[lng,lat,lng,lat,…], …]   (선 하나당 배열 하나)
import {
  AdditiveBlending,
  BufferAttribute,
  BufferGeometry,
  Color,
  LineBasicMaterial,
  LineSegments,
} from "three";

const GLOBE_RADIUS = 100; // three-globe 고정값
const DEG = Math.PI / 180;

export interface AdminLinesConfig {
  altitude: number;
  color: string;
  opacity: number;
  /** 이 고도부터 보이기 시작한다 (멀수록 고도가 크다) */
  fadeStart: number;
  /** 이 고도에서 최대 밝기 */
  fadeEnd: number;
}

/** 부드러운 계단 */
function smoothstep(x: number): number {
  const t = Math.min(1, Math.max(0, x));
  return t * t * (3 - 2 * t);
}

export function createAdminLines(lines: number[][], cfg: AdminLinesConfig) {
  // 선분 개수 = 각 폴리라인의 (정점 수 - 1)
  let segments = 0;
  for (const l of lines) segments += Math.max(0, l.length / 2 - 1);

  const positions = new Float32Array(segments * 2 * 3);
  const r = GLOBE_RADIUS * (1 + cfg.altitude);
  let o = 0;

  const put = (lng: number, lat: number) => {
    const phi = (90 - lat) * DEG;
    const theta = (90 - lng) * DEG;
    const s = Math.sin(phi);
    positions[o++] = r * s * Math.cos(theta);
    positions[o++] = r * Math.cos(phi);
    positions[o++] = r * s * Math.sin(theta);
  };

  for (const l of lines) {
    for (let i = 0; i + 3 < l.length; i += 2) {
      put(l[i], l[i + 1]);
      put(l[i + 2], l[i + 3]);
    }
  }

  const geom = new BufferGeometry();
  geom.setAttribute("position", new BufferAttribute(positions, 3));

  const material = new LineBasicMaterial({
    color: new Color(cfg.color),
    transparent: true,
    opacity: 0,
    depthWrite: false,
    blending: AdditiveBlending,
  });

  const object = new LineSegments(geom, material);
  object.frustumCulled = false;
  object.visible = false;

  /** 카메라 고도가 바뀔 때마다 부른다. 멀면 숨기고 가까울수록 진해진다. */
  function setAltitude(altitude: number) {
    // fadeStart(멀다) → 0, fadeEnd(가깝다) → 1
    const t = (cfg.fadeStart - altitude) / (cfg.fadeStart - cfg.fadeEnd);
    const k = smoothstep(t) * cfg.opacity;
    object.visible = k > 0.01;
    material.opacity = k;
  }

  function dispose() {
    geom.dispose();
    material.dispose();
  }

  return { object, setAltitude, dispose, segments };
}
