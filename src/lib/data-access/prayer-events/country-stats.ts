// country-prayer-stats repository — 국가별 기도 로그 축적 통계
// prayer_events(익명) 기반. 개인정보 없음 (SECURITY.md §7)
import type { SupabaseClient } from "@supabase/supabase-js";
import type { Locale } from "@/lib/i18n";

export interface CountryPrayerLog {
  code: string;
  emoji_flag: string | null;
  name: string;
  totalSessions: number;
  totalMinutes: number;
  lastPrayedAt: string | null;
}

/**
 * 국가별 기도 로그 축적 통계.
 * prayer_events를 country_code로 집계하고 countries 조인으로 국기/이름.
 */
export async function getCountryPrayerLogs(
  supabase: SupabaseClient,
  locale: Locale
): Promise<CountryPrayerLog[]> {
  const { data, error } = await supabase
    .from("prayer_events")
    .select(
      `country_code, duration_seconds, created_at,
       countries!inner(code, emoji_flag, country_translations(name, locale))`
    )
    .limit(5000);

  if (error) throw new Error("Failed to load country prayer logs");

  const rows = (data ?? []) as unknown as Array<{
    country_code: string;
    duration_seconds: number | null;
    created_at: string;
    countries: {
      code: string;
      emoji_flag: string | null;
      country_translations: { name: string; locale: string }[];
    } | null;
  }>;

  // 국가별 집계
  const map = new Map<
    string,
    { sessions: number; seconds: number; last: string; emoji: string | null; name: string }
  >();

  for (const row of rows) {
    const code = row.country_code;
    const entry = map.get(code) ?? {
      sessions: 0,
      seconds: 0,
      last: "",
      emoji: row.countries?.emoji_flag ?? null,
      name: pickName(row.countries?.country_translations, locale) ?? code,
    };
    entry.sessions += 1;
    entry.seconds += row.duration_seconds ?? 0;
    if (row.created_at > entry.last) entry.last = row.created_at;
    map.set(code, entry);
  }

  return [...map.entries()]
    .map(([code, e]) => ({
      code,
      emoji_flag: e.emoji,
      name: e.name,
      totalSessions: e.sessions,
      totalMinutes: Math.round(e.seconds / 60),
      lastPrayedAt: e.last || null,
    }))
    .sort((a, b) => b.totalSessions - a.totalSessions);
}

function pickName(
  translations: { name: string; locale: string }[] | undefined,
  locale: Locale
): string {
  const list = translations ?? [];
  return (
    list.find((t) => t.locale === locale)?.name ??
    list.find((t) => t.locale === "en")?.name ??
    list[0]?.name ??
    ""
  );
}
