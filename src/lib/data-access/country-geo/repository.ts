// country-geo — 좌표 → 국가 역지오코딩 (point-in-polygon)
// worldmonitor(AGPL)의 country-geometry 구현을 참고해 우리 스키마에 맞게 재작성
// 데이터: public/data/ne_110m_admin_0_countries.geojson (Natural Earth, 공개 도메인)
import { readFile } from "node:fs/promises";
import path from "node:path";

interface CountryGeometry {
  code: string; // ISO 3166-1 alpha-2
  name: string;
  bbox: [number, number, number, number]; // [minLon, minLat, maxLon, maxLat]
  polygons: [number, number][][][]; // polygon -> ring -> [lon, lat]
}

let cached: Map<string, CountryGeometry> | null = null;
let loadPromise: Promise<Map<string, CountryGeometry>> | null = null;

/** GeoJSON을 로드해 국가 경계 인덱스 구축 (캐시) */
async function loadCountryIndex(): Promise<Map<string, CountryGeometry>> {
  if (cached) return cached;
  if (loadPromise) return loadPromise;

  loadPromise = (async () => {
    const raw = await readFile(
      path.join(process.cwd(), "public", "data", "ne_110m_admin_0_countries.geojson"),
      "utf-8"
    );
    const geojson = JSON.parse(raw) as {
      features: Array<{
        properties?: { ISO_A2?: string; ADMIN?: string };
        geometry?: { type?: string; coordinates?: unknown };
      }>;
    };

    const index = new Map<string, CountryGeometry>();
    for (const feature of geojson.features) {
      const code = feature.properties?.ISO_A2?.trim().toUpperCase();
      const name = feature.properties?.ADMIN;
      if (!code || !name || !feature.geometry?.coordinates) continue;

      const polygons = normalizeGeometry(feature.geometry.type, feature.geometry.coordinates);
      if (polygons.length === 0) continue;

      const bbox = computeBbox(polygons);
      if (!bbox) continue;
      index.set(code, { code, name, bbox, polygons });
    }
    cached = index;
    return index;
  })();
  return loadPromise;
}

/** Polygon(3중)/MultiPolygon(4중) 좌표를 polygon 리스트로 정규화 */
function normalizeGeometry(
  type: string | undefined,
  coords: unknown
): [number, number][][][] {
  if (!Array.isArray(coords) || coords.length === 0) return [];
  const first = coords[0] as unknown;
  if (type === "Polygon") {
    return [coords as unknown as [number, number][][]];
  }
  if (type === "MultiPolygon") {
    return coords as unknown as [number, number][][][];
  }
  // 타입 누락 시 구조로 판별
  if (
    Array.isArray(first) &&
    Array.isArray(first[0]) &&
    Array.isArray((first[0] as unknown[])[0])
  ) {
    return coords as unknown as [number, number][][][];
  }
  return [coords as unknown as [number, number][][]];
}

function computeBbox(polygons: [number, number][][][]): [number, number, number, number] | null {
  let minLon = Infinity;
  let minLat = Infinity;
  let maxLon = -Infinity;
  let maxLat = -Infinity;
  let hasPoint = false;
  for (const polygon of polygons) {
    for (const ring of polygon) {
      for (const [lon, lat] of ring) {
        hasPoint = true;
        if (lon < minLon) minLon = lon;
        if (lat < minLat) minLat = lat;
        if (lon > maxLon) maxLon = lon;
        if (lat > maxLat) maxLat = lat;
      }
    }
  }
  return hasPoint ? [minLon, minLat, maxLon, maxLat] : null;
}

function pointInRing(lon: number, lat: number, ring: [number, number][]): boolean {
  let inside = false;
  for (let i = 0, j = ring.length - 1; i < ring.length; j = i++) {
    const [xi, yi] = ring[i];
    const [xj, yj] = ring[j];
    if (!xi || !yi || !xj || !yj) continue;
    const intersects =
      yi > lat !== yj > lat &&
      lon < ((xj - xi) * (lat - yi)) / (yj - yi || Number.EPSILON) + xi;
    if (intersects) inside = !inside;
  }
  return inside;
}

function pointInCountry(
  country: CountryGeometry,
  lon: number,
  lat: number
): boolean {
  const [minLon, minLat, maxLon, maxLat] = country.bbox;
  if (lon < minLon || lon > maxLon || lat < minLat || lat > maxLat) return false;

  for (const polygon of country.polygons) {
    const outer = polygon[0];
    if (!outer || !pointInRing(lon, lat, outer)) continue;
    // 홀(hole)은 제외 — 내부 구멍에 있으면 해당 국가 아님
    let inHole = false;
    for (let i = 1; i < polygon.length; i++) {
      if (polygon[i] && pointInRing(lon, lat, polygon[i])) {
        inHole = true;
        break;
      }
    }
    if (!inHole) return true;
  }
  return false;
}

/**
 * 위경도 좌표가 속한 국가 ISO 코드 반환.
 * @returns ISO 3166-1 alpha-2 또는 null
 */
export async function getCountryAtCoordinates(
  lon: number,
  lat: number
): Promise<string | null> {
  const index = await loadCountryIndex();
  for (const country of index.values()) {
    if (pointInCountry(country, lon, lat)) return country.code;
  }
  return null;
}

/** 특정 국가의 중심 좌표 [lon, lat] (bbox 중심) */
export async function getCountryCentroid(
  code: string
): Promise<[number, number] | null> {
  const index = await loadCountryIndex();
  const country = index.get(code.toUpperCase());
  if (!country) return null;
  const [minLon, minLat, maxLon, maxLat] = country.bbox;
  return [(minLon + maxLon) / 2, (minLat + maxLat) / 2];
}

/** 국가 경계가 로드되었는지 (빌드/SSG에서 데이터 존재 확인) */
export async function hasCountryGeometry(code: string): Promise<boolean> {
  const index = await loadCountryIndex();
  return index.has(code.toUpperCase());
}
