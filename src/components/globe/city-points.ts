// city-points — 도시 표시점 (GL-09)
//
// 별(GL-05)과 같은 파티클 레이어를 쓰다가 분리했다. 이유가 둘이다.
//  1. 그 레이어는 sizeAttenuation이 켜져 있다(별은 원근감이 있어야 한다).
//     도시는 월드 단위 크기라 확대할수록 화면에서 폭증해, 지구에 바짝 붙으면
//     도시 하나가 화면 한 구석을 덮는 흰 덩어리가 됐다.
//  2. 스프라이트가 없어 사각형으로 그려졌다.
//
// 여기서는 화면 픽셀 크기를 고정하고(sizeAttenuation 끔) 둥근 스프라이트를 쓴다.
// 지도 위의 표시점은 줌과 무관하게 같은 크기여야 읽힌다.
// 전부 한 지오메트리라 인구 구간을 나눠도 드로우콜은 구간 수만큼만 는다.
import {
  AdditiveBlending,
  BufferAttribute,
  BufferGeometry,
  CanvasTexture,
  Color,
  Group,
  Points,
  PointsMaterial,
} from "three";

const GLOBE_RADIUS = 100;
const DEG = Math.PI / 180;

export interface CityPoint {
  y: number; // 위도
  x: number; // 경도
  p: number; // 인구
}

export interface CityTier {
  minPop: number;
  /** 화면 픽셀 지름 */
  sizePx: number;
  color: string;
}

export interface CityPointsConfig {
  altitude: number;
  tiers: readonly CityTier[];
}

/** 둥근 표시점 스프라이트. 사각형으로 보이던 것을 없앤다. */
function makeDotTexture(): CanvasTexture {
  const size = 64;
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const ctx = c.getContext("2d")!;
  const g = ctx.createRadialGradient(size / 2, size / 2, 0, size / 2, size / 2, size / 2);
  g.addColorStop(0, "rgba(255,255,255,1)");
  g.addColorStop(0.5, "rgba(255,255,255,0.95)");
  g.addColorStop(0.75, "rgba(255,255,255,0.35)");
  g.addColorStop(1, "rgba(255,255,255,0)");
  ctx.fillStyle = g;
  ctx.fillRect(0, 0, size, size);
  return new CanvasTexture(c);
}

export function createCityPoints(cities: CityPoint[], cfg: CityPointsConfig) {
  const group = new Group();
  group.frustumCulled = false;

  const texture = makeDotTexture();
  const r = GLOBE_RADIUS * (1 + cfg.altitude);
  const materials: PointsMaterial[] = [];

  cfg.tiers.forEach((tier, i) => {
    const upper = i === 0 ? Infinity : cfg.tiers[i - 1].minPop;
    const members = cities.filter((c) => c.p >= tier.minPop && c.p < upper);
    if (members.length === 0) return;

    const pos = new Float32Array(members.length * 3);
    members.forEach((c, k) => {
      const phi = (90 - c.y) * DEG;
      const theta = (90 - c.x) * DEG;
      const s = Math.sin(phi);
      pos[k * 3] = r * s * Math.cos(theta);
      pos[k * 3 + 1] = r * Math.cos(phi);
      pos[k * 3 + 2] = r * s * Math.sin(theta);
    });

    const geom = new BufferGeometry();
    geom.setAttribute("position", new BufferAttribute(pos, 3));

    const mat = new PointsMaterial({
      size: tier.sizePx,
      color: new Color(tier.color),
      map: texture,
      transparent: true,
      depthWrite: false,
      // 줌과 무관하게 같은 화면 크기 — 이것이 핵심이다
      sizeAttenuation: false,
      blending: AdditiveBlending,
    });
    materials.push(mat);

    const pts = new Points(geom, mat);
    pts.frustumCulled = false;
    group.add(pts);
  });

  function dispose() {
    for (const child of group.children) {
      (child as Points).geometry.dispose();
    }
    for (const m of materials) m.dispose();
    texture.dispose();
  }

  return { group, dispose };
}
