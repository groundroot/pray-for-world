// prayer-wire repository — 기도 이벤트 → 기도 wire(연결선) 생성
// 이벤트가 발생한 대상 국가마다 선이 하나 구축되고, 이벤트 수가 dot 개수가 된다.
// 출발지는 기독교 국가(country_religions christianity ≥ 50%) 중 하나를 결정적으로 배정.
// 공개 데이터만 사용 (published 게이트, RLS) — prayer_events는 익명 (SECURITY.md §7)
import type { SupabaseClient } from "@supabase/supabase-js";

export interface PrayerWirePair {
  from: string; // 기독교 국가 ISO code (출발)
  to: string;   // 기도 대상 국가 ISO code (도착)
  fromLat: number;
  fromLng: number;
  toLat: number;
  toLng: number;
  events: number; // 이 국가로 향한 기도 이벤트 수 → dot 개수
}

const CHRISTIAN_THRESHOLD = 50; // 기독교 비율 50% 이상 → 출발지 후보
const MAX_WIRES = 18;           // 동시 표시 wire 최대 수 (시각적 가독성)
const EVENT_SAMPLE = 2000;      // 집계에 사용할 최근 이벤트 수

interface Point {
  code: string;
  lat: number;
  lng: number;
}

/**
 * 기도 이벤트 기반 wire 쌍 생성.
 * 좌표는 countries.latitude/longitude (국가 중심점, 개인 위치 아님 — SECURITY.md §1.3)
 */
export async function getPrayerWirePairs(
  supabase: SupabaseClient
): Promise<PrayerWirePair[]> {
  // 1. 최근 기도 이벤트 → 대상 국가별 집계
  const { data: eventRows, error: eventError } = await supabase
    .from("prayer_events")
    .select("country_code")
    .order("created_at", { ascending: false })
    .limit(EVENT_SAMPLE);

  if (eventError) throw new Error("Failed to load prayer events for wire");

  const counts = new Map<string, number>();
  for (const row of (eventRows ?? []) as unknown as { country_code: string }[]) {
    counts.set(row.country_code, (counts.get(row.country_code) ?? 0) + 1);
  }
  if (counts.size === 0) return []; // 이벤트 없으면 선도 없다

  const targetCodes = [...counts.entries()]
    .sort((a, b) => b[1] - a[1])
    .slice(0, MAX_WIRES)
    .map(([code]) => code);

  // 2. 출발지(기독교 국가) + 대상 국가 좌표
  const [sources, targets] = await Promise.all([
    getChristianSources(supabase),
    getCoords(supabase, targetCodes),
  ]);
  if (sources.length === 0) return [];

  // 3. 대상마다 출발지 결정적 배정 — 같은 국가는 항상 같은 선
  const pairs: PrayerWirePair[] = [];
  for (const code of targetCodes) {
    const to = targets.get(code);
    if (!to) continue;

    let from = sources[hashCode(code) % sources.length];
    if (from.code === code) {
      // 자기 자신으로 향하는 선 방지
      from = sources[(hashCode(code) + 1) % sources.length];
      if (from.code === code) continue;
    }

    pairs.push({
      from: from.code,
      to: code,
      fromLat: from.lat,
      fromLng: from.lng,
      toLat: to.lat,
      toLng: to.lng,
      events: counts.get(code) ?? 1,
    });
  }

  return pairs;
}

/** 기독교 비율 ≥50% 국가 (좌표 있는 것만) */
async function getChristianSources(supabase: SupabaseClient): Promise<Point[]> {
  const { data: religionData } = await supabase
    .from("religions")
    .select("id")
    .eq("code", "christianity")
    .single();
  const christianityId = religionData?.id;
  if (!christianityId) return [];

  const { data, error } = await supabase
    .from("country_religions")
    .select(`percentage, countries!inner(code, latitude, longitude, status)`)
    .eq("religion_id", christianityId)
    .eq("countries.status", "published")
    .gte("percentage", CHRISTIAN_THRESHOLD)
    .not("published_at", "is", null);

  if (error) throw new Error("Failed to load prayer wire sources");

  const rows = (data ?? []) as unknown as Array<{
    countries: { code: string; latitude: number | null; longitude: number | null } | null;
  }>;

  return rows.flatMap((row) => {
    const c = row.countries;
    if (!c || c.latitude == null || c.longitude == null) return [];
    return [{ code: c.code, lat: c.latitude, lng: c.longitude }];
  });
}

/** 대상 국가 코드 → 좌표 */
async function getCoords(
  supabase: SupabaseClient,
  codes: string[]
): Promise<Map<string, Point>> {
  if (codes.length === 0) return new Map();

  const { data, error } = await supabase
    .from("countries")
    .select("code, latitude, longitude")
    .in("code", codes);

  if (error) throw new Error("Failed to load prayer wire targets");

  const map = new Map<string, Point>();
  for (const c of (data ?? []) as unknown as Array<{
    code: string;
    latitude: number | null;
    longitude: number | null;
  }>) {
    if (c.latitude == null || c.longitude == null) continue;
    map.set(c.code, { code: c.code, lat: c.latitude, lng: c.longitude });
  }
  return map;
}

/** 국가 코드 → 안정적인 양수 해시 (출발지 배정용) */
function hashCode(code: string): number {
  let h = 0;
  for (let i = 0; i < code.length; i++) {
    h = (h * 31 + code.charCodeAt(i)) % 100_000;
  }
  return h;
}
