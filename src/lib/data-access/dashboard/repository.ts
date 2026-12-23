// dashboard repository — 본인 기도 세션 집계 (RLS-safe, 본인 데이터 한정)
// 기도일은 profiles.timezone 기준 (DATABASE_SCHEMA.md §5)
import type { SupabaseClient } from "@supabase/supabase-js";
import type { Locale } from "@/lib/i18n";
import type { DashboardStats } from "@/types/database";

export interface RecentSession {
  id: string;
  country_code: string;
  country_name: string;
  emoji_flag: string | null;
  duration_seconds: number;
  created_at: string;
}

/**
 * 개인 대시보드 통계 집계.
 * - 기도일 수: 사용자 timezone 기준, created_at 집계
 * - 국가 수 / 총 시간 / 세션 수
 */
export async function getDashboardStats(
  supabase: SupabaseClient,
  userId: string,
  timezone: string
): Promise<DashboardStats> {
  const tz = timezone || "UTC";

  const [daysRes, countriesRes, timeRes, sessionsRes] = await Promise.all([
    supabase
      .from("prayer_sessions")
      .select("created_at")
      .eq("user_id", userId)
      .order("created_at", { ascending: false }),
    supabase
      .from("prayer_sessions")
      .select("country_id")
      .eq("user_id", userId),
    supabase
      .from("prayer_sessions")
      .select("duration_seconds")
      .eq("user_id", userId),
    supabase
      .from("prayer_sessions")
      .select("id", { count: "exact", head: true })
      .eq("user_id", userId),
  ]);

  if (daysRes.error || countriesRes.error || timeRes.error || sessionsRes.error) {
    throw new Error("Failed to load dashboard stats");
  }

  // 기도일: timezone 기준 고유 날짜 (클라이언트 시각대 적용)
  const prayerDays = new Set(
    (daysRes.data ?? []).map((row) =>
      new Date(row.created_at).toLocaleDateString("en-CA", {
        timeZone: tz,
      })
    )
  ).size;

  const countries = new Set(
    (countriesRes.data ?? []).map((row) => row.country_id)
  ).size;

  const totalSeconds = (timeRes.data ?? []).reduce(
    (sum, row) => sum + (row.duration_seconds ?? 0),
    0
  );

  return {
    prayerDays,
    countries,
    totalSeconds,
    sessions: sessionsRes.count ?? 0,
  };
}

/** 본인이 기도한 국가의 ISO2 코드 (지도 표시용) */
export async function getPrayedCountryCodes(
  supabase: SupabaseClient,
  userId: string
): Promise<Set<string>> {
  const { data, error } = await supabase
    .from("prayer_sessions")
    .select("countries(code)")
    .eq("user_id", userId);
  if (error) throw new Error("Failed to load prayed countries");

  const rows = (data ?? []) as unknown as { countries: { code: string } | null }[];
  return new Set(rows.flatMap((row) => row.countries?.code ?? []));
}

/**
 * 최근 기도 세션 목록 (국가 정보 포함, 본인만)
 */
export async function getRecentSessions(
  supabase: SupabaseClient,
  userId: string,
  locale: Locale,
  limit = 10
): Promise<RecentSession[]> {
  const { data, error } = await supabase
    .from("prayer_sessions")
    .select(
      `id, duration_seconds, created_at,
       countries(code, emoji_flag, country_translations(name, locale))`
    )
    .eq("user_id", userId)
    .order("created_at", { ascending: false })
    .limit(limit);

  if (error) throw new Error("Failed to load recent sessions");

  return ((data ?? []) as unknown as RecentSessionRow[]).map((row) => {
    const translations = row.countries?.country_translations ?? [];
    const own = translations.find((t) => t.locale === locale);
    const ko = translations.find((t) => t.locale === "ko");
    const en = translations.find((t) => t.locale === "en");
    return {
      id: row.id,
      country_code: row.countries?.code ?? "",
      country_name: own?.name ?? en?.name ?? ko?.name ?? row.countries?.code ?? "",
      emoji_flag: row.countries?.emoji_flag ?? null,
      duration_seconds: row.duration_seconds,
      created_at: row.created_at,
    };
  });
}

type RecentSessionRow = {
  id: string;
  duration_seconds: number;
  created_at: string;
  countries: {
    code: string;
    emoji_flag: string | null;
    country_translations: { name: string; locale: string }[];
  } | null;
};
