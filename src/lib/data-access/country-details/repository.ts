// country-details repository — 국가 상세(정치·문화·사회·경제) + 지리 조회
// 공개, published 게이트 (RLS가 강제)
import type { SupabaseClient } from "@supabase/supabase-js";
import type { Locale } from "@/lib/i18n";

export interface CountryDetailInfo {
  governmentType: string | null;
  headOfState: string | null;
  independence: string | null;
  gdpNominalUsd: number | null;
  gdpPerCapitaUsd: number | null;
  currencyName: string | null;
  officialLanguage: string | null;
  literacyRate: number | null;
  lifeExpectancy: number | null;
  hdiRank: number | null;
  humanRightsNote: string | null;
  politicalNote: string | null;
  politicalSpectrumLabel: string | null;
  rulingPartyName: string | null;
  religiousFreedomNote: string | null;
  culturalNote: string | null;
  socialNote: string | null;
  economicNote: string | null;
  sourceName: string | null;
  referenceYear: number | null;
}

interface CountryDetailRow {
  government_type: string | null;
  head_of_state: string | null;
  independence: string | null;
  gdp_nominal_usd: number | null;
  gdp_per_capita_usd: number | null;
  currency_name: string | null;
  official_language: string | null;
  literacy_rate: number | null;
  life_expectancy: number | null;
  hdi_rank: number | null;
  human_rights_note: string | null;
  reference_year: number | null;
  source_id: string | null;
  country_detail_translations: Array<{
    locale: string;
    political_note: string | null;
    political_spectrum_label?: string | null;
    ruling_party_name?: string | null;
    religious_freedom_note?: string | null;
    cultural_note: string | null;
    social_note: string | null;
    economic_note: string | null;
  }>;
  sources: { id: string; name: string; url: string; organization: string | null } | null;
}

/**
 * 국가 상세 정보 조회 (published 게이트)
 * 번역 폴백: ko → en → null
 */
export async function getCountryDetails(
  supabase: SupabaseClient,
  countryId: string,
  locale: Locale
): Promise<CountryDetailInfo | null> {
  const { data, error } = await supabase
    .from("country_details")
    .select(
      `government_type, head_of_state, independence, gdp_nominal_usd, gdp_per_capita_usd,
       currency_name, official_language, literacy_rate, life_expectancy, hdi_rank,
       human_rights_note, reference_year, source_id,
       country_detail_translations(locale, political_note, political_spectrum_label, ruling_party_name, religious_freedom_note, cultural_note, social_note, economic_note),
       sources(id, name, url, organization)`
    )
    .eq("country_id", countryId)
    .not("published_at", "is", null)
    .maybeSingle();

  if (error || !data) return null;

  const row = data as unknown as CountryDetailRow;
  const translations = row.country_detail_translations ?? [];
  const fallbackOrder: Locale[] = [locale, "en"];
  const pick = (
    key:
      | "political_note"
      | "political_spectrum_label"
      | "ruling_party_name"
      | "religious_freedom_note"
      | "cultural_note"
      | "social_note"
      | "economic_note"
  ) => {
    for (const l of fallbackOrder) {
      const t = translations.find((tr) => tr.locale === l);
      if (t?.[key]) return t[key];
    }
    return null;
  };

  return {
    governmentType: row.government_type ?? null,
    headOfState: row.head_of_state ?? null,
    independence: row.independence ?? null,
    gdpNominalUsd: row.gdp_nominal_usd != null ? Number(row.gdp_nominal_usd) : null,
    gdpPerCapitaUsd: row.gdp_per_capita_usd != null ? Number(row.gdp_per_capita_usd) : null,
    currencyName: row.currency_name ?? null,
    officialLanguage: row.official_language ?? null,
    literacyRate: row.literacy_rate != null ? Number(row.literacy_rate) : null,
    lifeExpectancy: row.life_expectancy != null ? Number(row.life_expectancy) : null,
    hdiRank: row.hdi_rank ?? null,
    humanRightsNote: row.human_rights_note ?? null,
    politicalNote: pick("political_note"),
    politicalSpectrumLabel: pick("political_spectrum_label"),
    rulingPartyName: pick("ruling_party_name"),
    religiousFreedomNote: pick("religious_freedom_note"),
    culturalNote: pick("cultural_note"),
    socialNote: pick("social_note"),
    economicNote: pick("economic_note"),
    sourceName: row.sources?.name ?? null,
    referenceYear: row.reference_year ?? null,
  };
}

/**
 * 국가 경계 GeoJSON 조회 (published 게이트)
 * 좌표는 국가 경계 — 개인 위치 아님 (SECURITY.md §1.3)
 */
export async function getCountryGeo(
  supabase: SupabaseClient,
  countryId: string
): Promise<Record<string, unknown> | null> {
  const { data, error } = await supabase
    .from("country_geo")
    .select("geojson")
    .eq("country_id", countryId)
    .not("published_at", "is", null)
    .maybeSingle();

  if (error || !data) return null;
  return (data as unknown as { geojson: Record<string, unknown> }).geojson ?? null;
}
