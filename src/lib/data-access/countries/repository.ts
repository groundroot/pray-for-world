// country repository — countries / country_translations 조회 (공개, published만)
import type { SupabaseClient } from "@supabase/supabase-js";
import type { Locale } from "@/lib/i18n";
import capitalNamesKo from "@/lib/geo/capital-names-ko.json";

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
  /** 영어 원문 — 한국어 화면에서도 영어로 검색할 수 있게 함께 넘긴다 */
  capitalEn: string | null;
  population: number | null;
  region: string | null;
  subregion: string | null;
  is_priority: boolean;
  name: string;
  /** 게시된 상세 정보(country_details.published_at) 보유 여부 — 지구본 하이라이트용 */
  has_details: boolean;
}

export interface CountryFacts {
  areaKm2: number | null;
  timezone: string | null;
  currencyCode: string | null;
  callingCode: string | null;
  driveSide: "left" | "right" | null;
  internetTld: string | null;
}

export type CountryDetail = CountrySummary & { description: string | null } & CountryFacts;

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
  area_km2: number | null;
  timezone: string | null;
  currency_code: string | null;
  calling_code: string | null;
  drive_side: "left" | "right" | null;
  internet_tld: string | null;
  country_translations: {
    name: string;
    locale: string;
    description?: string | null;
  }[];
  country_details?: { country_id: string; published_at: string | null }[] | { country_id: string; published_at: string | null } | null;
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

/** DB의 수도는 영어 원문뿐이라 한국어 이름은 정적 표에서 찾고, 없으면 원문을 쓴다. */
function localCapital(code: string, capital: string | null, locale: Locale): string | null {
  if (!capital || locale !== "ko") return capital;
  return (capitalNamesKo as Record<string, string>)[code] ?? capital;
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
       country_translations!inner(name, locale),
       country_details(country_id, published_at)`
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
    capital: localCapital(row.code, row.capital, locale),
    capitalEn: row.capital,
    population: row.population,
    region: row.region,
    subregion: row.subregion,
    is_priority: row.is_priority,
    name: pickLocaleName(row.country_translations, locale),
    has_details: Array.isArray(row.country_details)
      ? row.country_details.some((d) => d.published_at != null)
      : row.country_details?.published_at != null,
  }));
}

/**
 * 단일 국가 조회 (published만). 로케일별 이름 폴백 적용.
 */
export async function getCountryByCode(
  supabase: SupabaseClient,
  code: string,
  locale: Locale
): Promise<CountryDetail | null> {
  const { data, error } = await supabase
    .from("countries")
    .select(
      `id, code, emoji_flag, capital, population, region, subregion, is_priority,
       area_km2, timezone, currency_code, calling_code, drive_side, internet_tld,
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
    capital: localCapital(row.code, row.capital, locale),
    capitalEn: row.capital,
    population: row.population,
    region: row.region,
    subregion: row.subregion,
    is_priority: row.is_priority,
    areaKm2: row.area_km2 ?? null,
    timezone: row.timezone ?? null,
    currencyCode: row.currency_code ?? null,
    callingCode: row.calling_code ?? null,
    driveSide: row.drive_side ?? null,
    internetTld: row.internet_tld ?? null,
    name: nameRow?.name ?? row.code,
    description: nameRow?.description ?? null,
    has_details: Array.isArray(row.country_details)
      ? row.country_details.some((d) => d.published_at != null)
      : row.country_details?.published_at != null,
  };
}
