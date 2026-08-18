// korea-wires — 대한민국 각 도시에서 전 세계로 뻗는 기도 라인.
//
// 이벤트 기반 wire(./wire.ts)와 목적이 다르다. 그쪽은 "실제로 기도가 일어난 곳"을 그리고,
// 여기는 "한국이 세계를 위해 기도한다"는 이 서비스의 전제를 화면에 세운다.
// 그래서 데이터가 없어도 선이 보이고, 출발지가 항상 국내 광역시다.
import type { SupabaseClient } from "@supabase/supabase-js";
import type { PrayerWirePair } from "./wire";

/** public/data/cities.json 한 행 중 필요한 것만 */
export interface SourceCity {
  n: string;
  y: number; // 위도
  x: number; // 경도
  c: string | null; // ISO2
}

export const KOREA_LINE_COUNT = 150;

interface TargetPoint {
  code: string;
  lat: number;
  lng: number;
}

/** 좌표가 있는 게시된 국가 (출발국 자신은 제외) */
async function getTargets(
  supabase: SupabaseClient,
  excludeCode: string
): Promise<TargetPoint[]> {
  const { data, error } = await supabase
    .from("countries")
    .select("code, latitude, longitude")
    .eq("status", "published")
    .not("latitude", "is", null)
    .not("longitude", "is", null)
    .neq("code", excludeCode)
    .order("code", { ascending: true });

  if (error) throw new Error("Failed to load prayer line targets");

  return ((data ?? []) as unknown as Array<{
    code: string;
    latitude: number | null;
    longitude: number | null;
  }>).flatMap((c) =>
    c.latitude == null || c.longitude == null
      ? []
      : [{ code: c.code, lat: c.latitude, lng: c.longitude }]
  );
}

/**
 * 도시 × 대상국 조합에서 최대 `max`개의 선을 만든다.
 *
 * 도시를 번갈아 배정한다(라운드로빈). 도시별로 몰아서 자르면 서울만 선이 잔뜩 붙고
 * 나머지 광역시는 한두 개만 남는다.
 */
export function buildKoreaWirePairs(
  cities: SourceCity[],
  targets: TargetPoint[],
  max = KOREA_LINE_COUNT
): PrayerWirePair[] {
  if (cities.length === 0 || targets.length === 0) return [];

  const pairs: PrayerWirePair[] = [];
  for (let i = 0; i < targets.length && pairs.length < max; i++) {
    const t = targets[i];
    const city = cities[i % cities.length];
    pairs.push({
      from: city.n,
      to: t.code,
      fromLat: city.y,
      fromLng: city.x,
      toLat: t.lat,
      toLng: t.lng,
      // 선 하나당 dot 하나. 150개가 동시에 흐르므로 이보다 키우면 화면이 흰 점으로 덮인다.
      events: 1,
    });
  }
  return pairs;
}

/**
 * 출발 도시. 광역시 9곳을 모두 쓰면 반도 전체에서 선이 터져 나와 지도가 안 보였다.
 * 한 점에서만 뻗게 하면 최소한 "어디서 오는지"는 읽힌다.
 */
export const SOURCE_CITIES = ["Seoul"];

/** 국내 도시 → 전 세계 기도 라인 */
export async function getKoreaWirePairs(
  supabase: SupabaseClient,
  cities: SourceCity[],
  sourceCode = "KR",
  max = KOREA_LINE_COUNT
): Promise<PrayerWirePair[]> {
  const sources = cities.filter(
    (c) => c.c === sourceCode && SOURCE_CITIES.includes(c.n)
  );
  if (sources.length === 0) return [];
  const targets = await getTargets(supabase, sourceCode);
  return buildKoreaWirePairs(sources, targets, max);
}
