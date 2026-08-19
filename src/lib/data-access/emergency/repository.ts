// emergency repository — 긴급 기도 이벤트 조회 (공개, 활성만)
// 재난·테러·전쟁·박해 등 특별 상황 (SECURITY.md §7 — 익명·국가 수준)
import type { SupabaseClient } from "@supabase/supabase-js";
import type { Locale } from "@/lib/i18n";

export type EmergencyType =
  | "disaster"
  | "terrorism"
  | "war"
  | "persecution"
  | "other";

export interface EmergencyEvent {
  id: string;
  country_code: string;
  type: EmergencyType;
  title: string;
  description: string | null;
  severity: "critical" | "high" | "moderate";
  started_at: string;
  emoji_flag: string | null;
  country_name: string;
}

/**
 * 활성 긴급 이벤트 조회 (published + ended_at null).
 * countries 조인으로 국기/이름 로케일 라벨.
 */
export async function getActiveEmergencyEvents(
  supabase: SupabaseClient,
  locale: Locale
): Promise<EmergencyEvent[]> {
  const { data, error } = await supabase
    .from("emergency_events")
    .select(
      `id, country_code, type, title, description, severity, started_at,
       countries!inner(code, emoji_flag, country_translations(name, locale))`
    )
    .not("published_at", "is", null)
    .is("ended_at", null)
    .order("started_at", { ascending: false });

  if (error) throw new Error("Failed to load emergency events");

  return ((data ?? []) as unknown as Array<{
    id: string;
    country_code: string;
    type: EmergencyType;
    title: string;
    description: string | null;
    severity: "critical" | "high" | "moderate";
    started_at: string;
    countries: {
      code: string;
      emoji_flag: string | null;
      country_translations: { name: string; locale: string }[];
    } | null;
  }>).map((row) => ({
    id: row.id,
    country_code: row.country_code,
    type: row.type,
    title: row.title,
    description: row.description,
    severity: row.severity,
    started_at: row.started_at,
    emoji_flag: row.countries?.emoji_flag ?? null,
    country_name: pickName(row.countries?.country_translations, locale) ?? row.country_code,
  }));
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
