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

type TopicRow = {
  id: string;
  category: string;
  is_urgent: boolean;
  prayer_topic_translations: {
    title: string;
    body: string | null;
    locale: string;
  }[];
};

/**
 * 국가별 기도제목 조회 (published만).
 * 로케일별 번역 fallback: ko → en → 원문.
 */
export async function getPrayerTopicsByCountry(
  supabase: SupabaseClient,
  countryCode: string,
  locale: Locale
): Promise<PrayerTopicSummary[]> {
  const { data, error } = await supabase
    .from("prayer_topics")
    .select(
      `id, category, is_urgent,
       prayer_topic_translations!inner(title, body, locale),
       countries!inner(code)`
    )
    .eq("status", "published")
    .eq("countries.code", countryCode)
    .order("sort_order", { ascending: true });

  if (error) throw new Error("Failed to load prayer topics");

  const fallbackOrder: Locale[] = [locale, "en"];

  return ((data ?? []) as unknown as TopicRow[]).map((row) => {
    const t = row.prayer_topic_translations;
    const translation = fallbackOrder
      .map((l) => t.find((tr) => tr.locale === l))
      .find(Boolean);
    return {
      id: row.id,
      category: row.category,
      is_urgent: row.is_urgent,
      title: translation?.title ?? "",
      body: translation?.body ?? null,
    };
  });
}
