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
on conflict (code) do update set
  area_km2 = excluded.area_km2,
  timezone = excluded.timezone,
  currency_code = excluded.currency_code,
  calling_code = excluded.calling_code,
  drive_side = excluded.drive_side,
  internet_tld = excluded.internet_tld,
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
on conflict (country_id) do update set
  government_type = excluded.government_type,
  head_of_state = excluded.head_of_state,
  independence = excluded.independence,
  gdp_nominal_usd = excluded.gdp_nominal_usd,
  gdp_per_capita_usd = excluded.gdp_per_capita_usd,
  currency_name = excluded.currency_name,
  official_language = excluded.official_language,
  literacy_rate = excluded.literacy_rate,
  life_expectancy = excluded.life_expectancy,
  hdi_rank = excluded.hdi_rank,
  human_rights_note = excluded.human_rights_note,
  source_id = excluded.source_id,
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

// ============================================================
// 4. 메인
// ============================================================
function main() {
  const facts = loadFacts();
  const details = loadDetails();
  const geo = loadGeo();

  if (facts.length === 0 && details.length === 0 && geo.length === 0) {
    console.error("[warn] 산출물 없음 — 먼저 npm run collect 실행");
  }

  const header = `-- seed.sql — 국가 정보 수집 산출물 (자동 생성, 수동 편집 금지)
-- 실행 전 출처(sources) 등록 필요:
--   insert into public.sources (name, organization, url, reference_year, verified_at) values
--     ('Wikipedia', 'Wikipedia', 'https://www.wikipedia.org', ${new Date().getFullYear()}, now())
--     on conflict (name) do nothing;
--   insert into public.sources (name, organization, url, reference_year, verified_at) values
--     ('Natural Earth', 'Natural Earth', 'https://www.naturalearthdata.com', ${new Date().getFullYear()}, now())
--     on conflict (name) do nothing;

`;

  const sql =
    header + genFactsSql(facts) + genDetailsSql(details) + genGeoSql(geo);

  writeFileSync(join(OUTPUT_DIR, "seed.sql"), sql);
  console.log(`[done] seed.sql 생성 (facts ${facts.length}, details ${details.length}, geo ${geo.length})`);
}

main();
