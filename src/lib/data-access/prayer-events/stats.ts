// prayer-events stats — 익명 기도 이벤트 기반 전역 집계 (SECURITY.md §7)
// 전역 통계는 prayer_events(익명, user_id 없음)로만 계산. 개별 사용자 행 노출 금지.
import type { SupabaseClient } from "@supabase/supabase-js";

export interface GlobalPrayerStats {
  totalSessions: number;
  totalMinutes: number;
  countriesPrayed: number;
  todaySessions: number;
  weekSessions: number;
  byCountry: { code: string; count: number }[];
  byMode: { mode: "silent" | "read"; count: number }[];
}

/**
 * 전역 기도 통계 집계 (익명 이벤트 기반).
 * prayer_events 공개 SELECT 정책(RLS)로 anon도 조회 가능.
 */
export async function getGlobalPrayerStats(
  supabase: SupabaseClient
): Promise<GlobalPrayerStats> {
  const now = new Date();
  const todayStart = new Date(now.getFullYear(), now.getMonth(), now.getDate());
  const weekStart = new Date(now);
  weekStart.setDate(now.getDate() - now.getDay()); // 주 시작 (일요일)

  const toIso = (d: Date) => d.toISOString();

  const [allRes, todayRes, weekRes, countryRes, modeRes] = await Promise.all([
    supabase
      .from("prayer_events")
      .select("duration_seconds", { count: "exact", head: false })
      .limit(5000),
    supabase
      .from("prayer_events")
      .select("id", { count: "exact", head: true })
      .gte("created_at", toIso(todayStart)),
    supabase
      .from("prayer_events")
      .select("id", { count: "exact", head: true })
      .gte("created_at", toIso(weekStart)),
    supabase
      .from("prayer_events")
      .select("country_code")
      .limit(5000),
    supabase
      .from("prayer_events")
      .select("mode")
      .limit(5000),
  ]);

  const rows = (allRes.data ?? []) as unknown as { duration_seconds: number | null }[];
  const countryRows = (countryRes.data ?? []) as unknown as { country_code: string }[];
  const modeRows = (modeRes.data ?? []) as unknown as { mode: "silent" | "read" }[];

  // 국가별 집계
  const countryCount = new Map<string, number>();
  for (const r of countryRows) {
    countryCount.set(r.country_code, (countryCount.get(r.country_code) ?? 0) + 1);
  }
  const byCountry = [...countryCount.entries()]
    .map(([code, count]) => ({ code, count }))
    .sort((a, b) => b.count - a.count)
    .slice(0, 5);

  // 모드별 집계
  const modeCount: Record<string, number> = { silent: 0, read: 0 };
  for (const r of modeRows) {
    modeCount[r.mode] = (modeCount[r.mode] ?? 0) + 1;
  }
  const byMode = (Object.entries(modeCount) as [("silent" | "read"), number][])
    .filter(([, count]) => count > 0)
    .map(([mode, count]) => ({ mode, count }));

  return {
    totalSessions: allRes.count ?? rows.length,
    totalMinutes: Math.round(
      rows.reduce((sum, r) => sum + (r.duration_seconds ?? 0), 0) / 60
    ),
    countriesPrayed: countryCount.size,
    todaySessions: todayRes.count ?? 0,
    weekSessions: weekRes.count ?? 0,
    byCountry,
    byMode,
  };
}
