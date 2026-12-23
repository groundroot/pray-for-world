// prayer-topics repository — 기도제목 조회 (공개, published만, 로케일별 번역)
import type { SupabaseClient } from "@supabase/supabase-js";
import type { Locale } from "@/lib/i18n";

export interface PrayerTopicSummary {
  id: string;
  category: string;
  is_urgent: boolean;
  title: string;
  body: string | null;
}

export interface PrayerTopicHistory {
  id: string;
  category: string;
  is_urgent: boolean;
  title: string;
  body: string | null;
  valid_from: string | null;
  valid_until: string | null;
}

type TopicRow = {
  id: string;
  category: string;
  is_urgent: boolean;
  valid_from: string | null;
  valid_until: string | null;
  prayer_topic_translations: {
    title: string;
    body: string | null;
    locale: string;
  }[];
};

function pickTranslation(
  translations: TopicRow["prayer_topic_translations"],
  locale: Locale
) {
  const fallbackOrder: Locale[] = [locale, "en"];
  return fallbackOrder
    .map((l) => translations.find((tr) => tr.locale === l))
    .find(Boolean);
}

/**
 * 국가별 현재 기도제목 조회 (published + valid_until is null).
 * 로케일별 번역 fallback: ko → en.
 */
export async function getPrayerTopicsByCountry(
  supabase: SupabaseClient,
  countryCode: string,
  locale: Locale
): Promise<PrayerTopicSummary[]> {
  const { data, error } = await supabase
    .from("prayer_topics")
    .select(
      `id, category, is_urgent, valid_from, valid_until,
       prayer_topic_translations!inner(title, body, locale),
       countries!inner(code)`
    )
    .eq("status", "published")
    .eq("countries.code", countryCode)
    .is("valid_until", null)
    .order("sort_order", { ascending: true });

  if (error) throw new Error("Failed to load prayer topics");

  return ((data ?? []) as unknown as TopicRow[]).map((row) => {
    const translation = pickTranslation(row.prayer_topic_translations, locale);
    return {
      id: row.id,
      category: row.category,
      is_urgent: row.is_urgent,
      title: translation?.title ?? "",
      body: translation?.body ?? null,
    };
  });
}

/**
 * 국가별 이전 기도제목 히스토리 조회 (published + valid_until is not null).
 * 최신 기간부터 내림차순.
 */
export async function getPrayerTopicHistory(
  supabase: SupabaseClient,
  countryCode: string,
  locale: Locale
): Promise<PrayerTopicHistory[]> {
  const { data, error } = await supabase
    .from("prayer_topics")
    .select(
      `id, category, is_urgent, valid_from, valid_until,
       prayer_topic_translations!inner(title, body, locale),
       countries!inner(code)`
    )
    .eq("status", "published")
    .eq("countries.code", countryCode)
    .not("valid_until", "is", null)
    .order("valid_from", { ascending: false });

  if (error) throw new Error("Failed to load prayer topic history");

  return ((data ?? []) as unknown as TopicRow[]).map((row) => {
    const translation = pickTranslation(row.prayer_topic_translations, locale);
    return {
      id: row.id,
      category: row.category,
      is_urgent: row.is_urgent,
      title: translation?.title ?? "",
      body: translation?.body ?? null,
      valid_from: row.valid_from,
      valid_until: row.valid_until,
    };
  });
}

/** 현재 기도제목이 게시된 국가 코드 (중복 없음) */
export async function getCountryCodesWithTopics(
  supabase: SupabaseClient
): Promise<string[]> {
  const { data, error } = await supabase
    .from("prayer_topics")
    .select("countries!inner(code)")
    .eq("status", "published")
    .is("valid_until", null);

  if (error) throw new Error("Failed to load prayer topic countries");
  const rows = (data ?? []) as unknown as { countries: { code: string } }[];
  return [...new Set(rows.map((row) => row.countries.code))];
}
