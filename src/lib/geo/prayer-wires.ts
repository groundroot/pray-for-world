// prayer-wires — 내가 있는 나라에서 다른 나라로 이어지는 기도 wire
//
// 좌표는 국가 중심점이다. 개인 위치가 아니다 (SECURITY.md §1.3).
import worldMap from "./world-map.json";

const { shapes } = worldMap;

/** 지구본용: 한 나라에서 나머지 모든 나라로. 모르는 국가 코드면 빈 배열. */
export function wiresFrom(code: string) {
  const from = shapes.find((s) => s.code === code);
  if (!from) return [];
  return shapes
    .filter((s) => s !== from)
    .map((to) => ({
      from: code,
      to: to.code,
      fromLat: from.lat,
      fromLng: from.lng,
      toLat: to.lat,
      toLng: to.lng,
      // 선 하나당 dot 하나. 더 늘리면 화면이 흰 점으로 덮인다
      events: 1,
    }));
}

/** 평면 지도용: 위로 휘는 곡선의 SVG 경로 */
export function flatWires(code: string, targets: ReadonlySet<string>) {
  const from = shapes.find((s) => s.code === code);
  if (!from) return [];
  return shapes
    .filter((s) => s !== from && targets.has(s.code))
    .map((to) => {
      const distance = Math.hypot(to.x - from.x, to.y - from.y);
      const cx = (from.x + to.x) / 2;
      const cy = (from.y + to.y) / 2 - distance * 0.28;
      return {
        code: to.code,
        distance,
        d: `M${from.x},${from.y}Q${cx.toFixed(1)},${cy.toFixed(1)} ${to.x},${to.y}`,
      };
    });
}
