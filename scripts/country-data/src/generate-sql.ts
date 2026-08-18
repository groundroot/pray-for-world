// scripts/country-data — JSONL 산출물 → SQL 시드 생성
//
// 사용: npx tsx src/generate-sql.ts
// 산출물: output/seed.sql
//
// 원칙 (SECURITY.md §6):
// - 모든 행은 draft 상태(published_at = null)로 저장 → 에디터 검토 후 게시
// - 출처·기준 연도 포함 (sources 테이블 참조)
// - 멱등성: on conflict ... do update (재실행 안전)

import { readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import type { RawCountryFact, RawCountryDetail, RawGeoFeature } from "./types.js";

const OUTPUT_DIR = join(import.meta.dirname, "..", "output");

function readLines(file: string): string[] {
  try {
    const raw = readFileSync(join(OUTPUT_DIR, file), "utf-8");
    return raw.split("\n").filter(Boolean);
  } catch {
    return [];
  }
}

// ============================================================
// 1. JSONL → 객체
// ============================================================
function loadFacts(): RawCountryFact[] {
  return readLines("countries.jsonl").map((l) => JSON.parse(l) as RawCountryFact);
}
function loadDetails(): RawCountryDetail[] {
  return readLines("details.jsonl").map((l) => JSON.parse(l) as RawCountryDetail);
}
function loadGeo(): RawGeoFeature[] {
  return readLines("geo.jsonl").map((l) => JSON.parse(l) as RawGeoFeature);
}
interface RawDescription { code: string; description: string }
function loadDescriptions(): RawDescription[] {
  return readLines("descriptions.jsonl").map((l) => JSON.parse(l) as RawDescription);
}

// ============================================================
// 2. SQL 이스케이프
// ============================================================
function sqlStr(v: string | null): string {
  if (v === null || v === undefined) return "null";
  return `'${v.replace(/'/g, "''")}'`;
}
function sqlNum(v: number | null): string {
  return v === null || v === undefined || Number.isNaN(v) ? "null" : String(v);
}

// ============================================================
// 3. SQL 생성
// ============================================================
function genFactsSql(facts: RawCountryFact[]): string {
  if (facts.length === 0) return "-- (countries 산출물 없음)\n";
  const rows = facts.map((f) => {
    const drive = f.driveSide === "left" || f.driveSide === "right" ? sqlStr(f.driveSide) : "null";
    return `  (${sqlStr(f.code)}, ${sqlNum(f.areaKm2)}, ${sqlStr(f.timezone)}, ${sqlStr(f.currencyCode)}, ${sqlStr(f.callingCode)}, ${drive}, ${sqlStr(f.internetTld)})`;
  });
  return `-- countries 기본 팩트 (draft 상태로 저장, 검토 후 게시)
insert into public.countries (code, area_km2, timezone, currency_code, calling_code, drive_side, internet_tld) values
${rows.join(",\n")}
-- coalesce: 수집값이 비어 있으면 기존 값을 유지한다.
-- 그냥 덮으면 이미 있던 값이 null로 지워진다 (인도 timezone이 실제로 그랬다).
on conflict (code) do update set
  area_km2 = coalesce(excluded.area_km2, public.countries.area_km2),
  timezone = coalesce(excluded.timezone, public.countries.timezone),
  currency_code = coalesce(excluded.currency_code, public.countries.currency_code),
  calling_code = coalesce(excluded.calling_code, public.countries.calling_code),
  drive_side = coalesce(excluded.drive_side, public.countries.drive_side),
  internet_tld = coalesce(excluded.internet_tld, public.countries.internet_tld),
  updated_at = now();

`;
}

function genDetailsSql(details: RawCountryDetail[]): string {
  if (details.length === 0) return "-- (details 산출물 없음)\n";
  const sourceId = "(select id from public.sources where name = 'Wikipedia')";
  const rows = details.map((d) => {
    return `  ((select id from public.countries where code = ${sqlStr(d.code)}), ${sqlStr(d.governmentType)}, ${sqlStr(d.headOfState)}, ${sqlStr(d.independence)}, ${sqlNum(d.gdpNominalUsd)}, ${sqlNum(d.gdpPerCapitaUsd)}, ${sqlStr(d.currencyName)}, ${sqlStr(d.officialLanguage)}, ${sqlNum(d.literacyRate)}, ${sqlNum(d.lifeExpectancy)}, ${sqlNum(d.hdiRank)}, ${sqlStr(d.humanRightsNote)}, ${sourceId}, ${sqlNum(d.referenceYear)})`;
  });
  return `-- country_details (draft, published_at = null → 검토 후 게시)
insert into public.country_details (country_id, government_type, head_of_state, independence, gdp_nominal_usd, gdp_per_capita_usd, currency_name, official_language, literacy_rate, life_expectancy, hdi_rank, human_rights_note, source_id, reference_year) values
${rows.join(",\n")}
-- coalesce로 기존 값을 보존한다. 단 human_rights_note는 의도적으로 비운다 —
-- 이전 파이프라인이 넣어 둔 위키백과 국가 개요를 걷어내는 것이 이 마이그레이션의 목적 중 하나다.
on conflict (country_id) do update set
  government_type = coalesce(excluded.government_type, public.country_details.government_type),
  head_of_state = coalesce(excluded.head_of_state, public.country_details.head_of_state),
  independence = coalesce(excluded.independence, public.country_details.independence),
  gdp_nominal_usd = coalesce(excluded.gdp_nominal_usd, public.country_details.gdp_nominal_usd),
  gdp_per_capita_usd = coalesce(excluded.gdp_per_capita_usd, public.country_details.gdp_per_capita_usd),
  currency_name = coalesce(excluded.currency_name, public.country_details.currency_name),
  official_language = coalesce(excluded.official_language, public.country_details.official_language),
  literacy_rate = coalesce(excluded.literacy_rate, public.country_details.literacy_rate),
  life_expectancy = coalesce(excluded.life_expectancy, public.country_details.life_expectancy),
  hdi_rank = coalesce(excluded.hdi_rank, public.country_details.hdi_rank),
  human_rights_note = null,
  source_id = coalesce(excluded.source_id, public.country_details.source_id),
  reference_year = excluded.reference_year,
  updated_at = now();

`;
}

function genGeoSql(geo: RawGeoFeature[]): string {
  if (geo.length === 0) return "-- (geo 산출물 없음 — data/에 Natural Earth 파일 필요)\n";
  const sourceId = "(select id from public.sources where name = 'Natural Earth')";
  const rows = geo.map((g) => {
    const geojson = JSON.stringify(g.geojson).replace(/'/g, "''");
    return `  ((select id from public.countries where code = ${sqlStr(g.code)}), '${geojson}'::jsonb, ${sourceId})`;
  });
  return `-- country_geo (국가 경계, draft — 검토 후 게시)
insert into public.country_geo (country_id, geojson, source_id) values
${rows.join(",\n")}
on conflict (country_id) do update set
  geojson = excluded.geojson,
  source_id = excluded.source_id,
  updated_at = now();

`;
}

/**
 * 출처 등록. sources에는 name 유니크 제약이 없어 on conflict을 쓸 수 없다 —
 * 존재하지 않을 때만 넣는 방식으로 멱등성을 만든다.
 */
function genSourcesSql(year: number): string {
  const src = (name: string, org: string, url: string) => `insert into public.sources (name, organization, url, reference_year, verified_at)
select ${sqlStr(name)}, ${sqlStr(org)}, ${sqlStr(url)}, ${year}, now()
where not exists (select 1 from public.sources where name = ${sqlStr(name)});`;

  return `-- 출처 등록 (없을 때만)
${src("Wikipedia", "Wikimedia Foundation", "https://www.wikipedia.org")}
${src("Wikidata", "Wikimedia Foundation", "https://www.wikidata.org")}
${src("Natural Earth", "Natural Earth", "https://www.naturalearthdata.com")}

`;
}

/**
 * 국가 개요 → country_translations.description (영문 로케일).
 * name/slug은 NOT NULL이라 insert가 아니라 update로만 채운다 —
 * 번역 행이 없는 국가는 건너뛴다 (없는 이름을 지어내지 않는다).
 */
function genDescriptionsSql(descs: RawDescription[]): string {
  if (descs.length === 0) return "-- (descriptions 산출물 없음)\n";
  const rows = descs.map(
    (d) => `  (${sqlStr(d.code)}, ${sqlStr(d.description)})`
  );
  return `-- 국가 개요 (en). 이전 파이프라인은 이 내용을 human_rights_note에 넣고 있었다.
update public.country_translations ct
set description = v.description
from (values
${rows.join(",\n")}
) as v(code, description)
join public.countries c on c.code = v.code
where ct.country_id = c.id and ct.locale = 'en';

`;
}

// ============================================================
// 4. 메인
// ============================================================
function main() {
  const facts = loadFacts();
  const details = loadDetails();
  const geo = loadGeo();
  const descs = loadDescriptions();

  if (facts.length === 0 && details.length === 0 && geo.length === 0) {
    console.error("[warn] 산출물 없음 — 먼저 npm run collect 실행");
  }

  const year = new Date().getFullYear();
  const header = `-- seed.sql — 국가 정보 수집 산출물 (자동 생성, 수동 편집 금지)
--
-- 생성: scripts/country-data — npm run collect:all
-- 원칙 (SECURITY.md §6): 새 행은 draft(published_at = null), 검토 후 게시
--
-- 주의: country_details의 human_rights_note를 null로 덮어쓴다.
--       이전 파이프라인이 위키백과 국가 개요를 이 필드에 넣어 두었고,
--       그 내용은 이제 country_translations.description으로 옮긴다.
--       인권 요약은 에디터가 직접 쓸 자리다.

`;

  const sql =
    header +
    genSourcesSql(year) +
    genFactsSql(facts) +
    genDetailsSql(details) +
    genDescriptionsSql(descs) +
    genGeoSql(geo);

  writeFileSync(join(OUTPUT_DIR, "seed.sql"), sql);
  console.log(`[done] seed.sql 생성 (facts ${facts.length}, details ${details.length}, descriptions ${descs.length}, geo ${geo.length})`);
}

main();
