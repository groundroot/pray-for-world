// country-indicators repository — 종교·선교·박해 지표 조회 (공개, published 게이트)
import type { SupabaseClient } from "@supabase/supabase-js";

export interface ReligionShare {
  code: string;
  percentage: number | null;
}

export interface MissionIndicator {
  unreached_people_groups: number | null;
  evangelized_percent: number | null;
  bible_translation_status: string | null;
  missionary_access: string | null;
  reference_year: number | null;
  source_name: string | null;
}

export interface PersecutionIndicator {
  wwl_rank: number | null;
  wwl_level: string | null;
  government_restrictions: string | null;
  social_hostilities: string | null;
  reference_year: number | null;
  source_name: string | null;
  updated_at: string | null;
}

/**
 * 국가별 종교 구성 조회 (published 국가 + published_at 게이트, RLS가 강제)
 */
export async function getCountryReligions(
  supabase: SupabaseClient,
  countryId: string
): Promise<ReligionShare[]> {
  const { data, error } = await supabase
    .from("country_religions")
    .select(`percentage, religions(code)`)
    .eq("country_id", countryId);

  if (error) throw new Error("Failed to load religions");
  return ((data ?? []) as unknown as {
    percentage: number | null;
    religions: { code: string } | null;
  }[]).map((row) => ({
    code: row.religions?.code ?? "other",
    percentage: row.percentage,
  }));
}

/**
 * 출처 이름 조회 (public_sources 뷰 — 공개 메타데이터만)
 */
async function getSourceName(
  supabase: SupabaseClient,
  sourceId: string | null
): Promise<string | null> {
  if (!sourceId) return null;
  const { data, error } = await supabase
    .from("public_sources")
    .select("name")
    .eq("id", sourceId)
    .single();
  if (error || !data) return null;
  return (data as { name: string }).name;
}

/**
 * 국가별 선교 지표 조회
 */
export async function getMissionIndicator(
  supabase: SupabaseClient,
  countryId: string
): Promise<MissionIndicator | null> {
  const { data, error } = await supabase
    .from("mission_status")
    .select(
      `unreached_people_groups, evangelized_percent, bible_translation_status,
       missionary_access, reference_year, source_id`
    )
    .eq("country_id", countryId)
    .single();

  if (error) return null;
  const row = data as unknown as {
    unreached_people_groups: number | null;
    evangelized_percent: number | null;
    bible_translation_status: string | null;
    missionary_access: string | null;
    reference_year: number | null;
    source_id: string | null;
  };
  return {
    unreached_people_groups: row.unreached_people_groups,
    evangelized_percent: row.evangelized_percent,
    bible_translation_status: row.bible_translation_status,
    missionary_access: row.missionary_access,
    reference_year: row.reference_year,
    source_name: await getSourceName(supabase, row.source_id),
  };
}

/**
 * 국가별 박해 지표 조회
 */
export async function getPersecutionIndicator(
  supabase: SupabaseClient,
  countryId: string
): Promise<PersecutionIndicator | null> {
  const { data, error } = await supabase
    .from("persecution_status")
    .select(
      `wwl_rank, wwl_level, government_restrictions, social_hostilities,
       reference_year, source_id, updated_at`
    )
    .eq("country_id", countryId)
    .single();

  if (error) return null;
  const row = data as unknown as {
    wwl_rank: number | null;
    wwl_level: string | null;
    government_restrictions: string | null;
    social_hostilities: string | null;
    reference_year: number | null;
    source_id: string | null;
    updated_at: string | null;
  };
  return {
    wwl_rank: row.wwl_rank,
    wwl_level: row.wwl_level,
    government_restrictions: row.government_restrictions,
    social_hostilities: row.social_hostilities,
    reference_year: row.reference_year,
    source_name: await getSourceName(supabase, row.source_id),
    updated_at: row.updated_at,
  };
}
