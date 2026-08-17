// prayer-events repository — 익명 기도 이벤트 조회 (공개 wire용)
// 개인정보 없음 (user_id 없음, 국가 코드만) — SECURITY.md §7
import type { SupabaseClient } from "@supabase/supabase-js";

export interface PrayerEvent {
  id: string;
  country_code: string;
  mode: "silent" | "read";
  duration_seconds: number | null;
  created_at: string;
}

/**
 * 최근 기도 이벤트 조회 (prayer wire 초기 로드용).
 * 공개 SELECT 정책 (RLS) — 익명 이벤트만 노출.
 */
export async function getRecentPrayerEvents(
  supabase: SupabaseClient,
  limit = 12
): Promise<PrayerEvent[]> {
  const { data, error } = await supabase
    .from("prayer_events")
    .select("id, country_code, mode, duration_seconds, created_at")
    .order("created_at", { ascending: false })
    .limit(limit);

  if (error) throw new Error("Failed to load prayer events");
  return (data ?? []) as unknown as PrayerEvent[];
}
