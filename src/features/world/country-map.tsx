// country-map — 국가 경계 GeoJSON → 인라인 SVG 지도 (서버 컴포넌트)
// 외부 지도 타일·요청 없음 (PWA 오프라인, SECURITY.md §13)
// 좌표는 국가 경계 — 개인 위치 아님 (SECURITY.md §1.3)

type Ring = number[][];        // [lon, lat][] 닫힌 고리
type Polygon = Ring[];         // Polygon.coordinates
type MultiPolygon = Polygon[]; // MultiPolygon.coordinates

interface Bounds {
  minLon: number;
  maxLon: number;
  minLat: number;
  maxLat: number;
}

/** Polygon(3중)과 MultiPolygon(4중)을 polygon 리스트로 정규화 */
function toPolygons(coords: unknown): Polygon[] {
  if (!Array.isArray(coords) || coords.length === 0) return [];
  const first = coords[0] as unknown;
  // MultiPolygon: [[ [ [lon,lat]... ]... ], ...] — 첫 요소가 Polygon(배열의 배열)이면 MultiPolygon
  if (Array.isArray(first) && Array.isArray(first[0]) && Array.isArray((first[0] as unknown[])[0])) {
    return coords as unknown as MultiPolygon;
  }
  // Polygon: [ [ [lon,lat]... ]... ]
  return [coords as unknown as Polygon];
}

function getBounds(polygons: Polygon[]): Bounds {
  let minLon = Infinity;
  let maxLon = -Infinity;
  let minLat = Infinity;
  let maxLat = -Infinity;

  for (const poly of polygons) {
    for (const ring of poly) {
      for (const [lon, lat] of ring) {
        if (lon < minLon) minLon = lon;
        if (lon > maxLon) maxLon = lon;
        if (lat < minLat) minLat = lat;
        if (lat > maxLat) maxLat = lat;
      }
    }
  }
  if (minLon === Infinity) return { minLon: -180, maxLon: 180, minLat: -90, maxLat: 90 };
  return { minLon, maxLon, minLat, maxLat };
}

function project(
  lon: number,
  lat: number,
  bounds: Bounds,
  width: number,
  height: number,
  padding: number
): [number, number] {
  const spanLon = Math.max(bounds.maxLon - bounds.minLon, 0.5);
  const spanLat = Math.max(bounds.maxLat - bounds.minLat, 0.5);
  const x = padding + ((lon - bounds.minLon) * (width - padding * 2)) / spanLon;
  const y = padding + ((bounds.maxLat - lat) * (height - padding * 2)) / spanLat;
  return [x, y];
}

function ringToPath(
  ring: Ring,
  bounds: Bounds,
  width: number,
  height: number,
  padding: number
): string {
  return ring
    .map(([lon, lat], i) => {
      const [x, y] = project(lon, lat, bounds, width, height, padding);
      return `${i === 0 ? "M" : "L"}${x.toFixed(1)},${y.toFixed(1)}`;
    })
    .join(" ") + " Z";
}

/**
 * GeoJSON Feature(Polygon/MultiPolygon) → 하이라이트 SVG.
 * 해당 국가만 단색으로 표시.
 */
export function CountryMap({
  geojson,
  className,
}: {
  geojson: Record<string, unknown>;
  className?: string;
}) {
  const geometry = geojson.geometry as
    | { type: "Polygon"; coordinates: unknown }
    | { type: "MultiPolygon"; coordinates: unknown }
    | undefined;

  if (!geometry || (geometry.type !== "Polygon" && geometry.type !== "MultiPolygon")) {
    return null;
  }

  const polygons = toPolygons(geometry.coordinates);
  if (polygons.length === 0) return null;

  const bounds = getBounds(polygons);
  const width = 320;
  const height = 200;
  const padding = 8;

  const paths = polygons.map((polygon, i) => (
    <path
      key={i}
      d={polygon.map((ring) => ringToPath(ring, bounds, width, height, padding)).join(" ")}
      // 지구본에서 금색 하이라이트를 걷어낸 것과 같은 처리 —
      // 통짜로 칠하면 데이터 지도처럼 보인다. 옅은 면 + 또렷한 윤곽선.
      fill="rgba(122,180,230,0.16)"
      stroke="rgba(150,200,240,0.85)"
      strokeWidth="0.9"
      strokeLinejoin="round"
    />
  ));

  return (
    <svg
      viewBox={`0 0 ${width} ${height}`}
      className={className}
      role="img"
      aria-label="country map"
    >
      {paths}
    </svg>
  );
}
