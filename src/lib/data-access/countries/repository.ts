// country repository — countries / country_translations 조회 (공개, published만)
import type { SupabaseClient } from "@supabase/supabase-js";
import type { Locale } from "@/lib/i18n";

export interface CountryListParams {
  locale: Locale;
  region?: string;
  search?: string;
}

export interface CountrySummary {
  id: string;
  code: string;
  emoji_flag: string | null;
  capital: string | null;
  population: number | null;
  region: string | null;
  subregion: string | null;
  is_priority: boolean;
  name: string;
}

// Supabase 응답 타입 (select는 any 기반 — DB 타입 생성 전까지)
type CountryRow = {
  id: string;
  code: string;
  emoji_flag: string | null;
  capital: string | null;
  population: number | null;
  region: string | null;
  subregion: string | null;
  is_priority: boolean;
  country_translations: {
    name: string;
    locale: string;
    description?: string | null;
  }[];
};

function pickLocaleName(
  translations: CountryRow["country_translations"],
  locale: Locale
): string {
  const fallbackOrder: Locale[] = [locale, "en"];
  const row = fallbackOrder
    .map((l) => translations.find((t) => t.locale === l))
    .find(Boolean);
  return row?.name ?? "";
}

/**
 * 국가 목록 조회 (published만). 로케일별 이름, fallback: ko → en.
 * RLS가 published 게이트를 강제하므로 anon 키로도 안전하다.
 */
export async function getCountries(
  supabase: SupabaseClient,
  { locale, region, search }: CountryListParams
): Promise<CountrySummary[]> {
  let query = supabase
    .from("countries")
    .select(
      `id, code, emoji_flag, capital, population, region, subregion, is_priority,
       country_translations!inner(name, locale)`
    )
    .eq("status", "published")
    .order("code", { ascending: true });

  if (region && region !== "all") {
    query = query.eq("region", region);
  }

  if (search) {
    query = query.or(`country_translations.name.ilike.%${search}%`);
  }

  const { data, error } = await query;
  if (error) throw new Error("Failed to load countries");

  return ((data ?? []) as unknown as CountryRow[]).map((row) => ({
    id: row.id,
    code: row.code,
    emoji_flag: row.emoji_flag,
    capital: row.capital,
    population: row.population,
    region: row.region,
    subregion: row.subregion,
    is_priority: row.is_priority,
    name: pickLocaleName(row.country_translations, locale),
  }));
}

/**
 * 단일 국가 조회 (published만). 로케일별 이름 폴백 적용.
 */
export async function getCountryByCode(
  supabase: SupabaseClient,
  code: string,
  locale: Locale
): Promise<(CountrySummary & { description: string | null }) | null> {
  const { data, error } = await supabase
    .from("countries")
    .select(
      `id, code, emoji_flag, capital, population, region, subregion, is_priority,
       country_translations(name, locale, description)`
    )
    .eq("code", code)
    .eq("status", "published")
    .single();

  if (error) return null;
  if (!data) return null;

  const row = data as unknown as CountryRow;
  const nameRow =
    [locale, "en"]
      .map((l) => row.country_translations.find((t) => t.locale === l))
      .find(Boolean) ?? row.country_translations[0];

  return {
    id: row.id,
    code: row.code,
    emoji_flag: row.emoji_flag,
    capital: row.capital,
    population: row.population,
    region: row.region,
    subregion: row.subregion,
    is_priority: row.is_priority,
    name: nameRow?.name ?? row.code,
    description: nameRow?.description ?? null,
  };
}
