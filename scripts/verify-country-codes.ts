// scripts/verify-country-codes.ts — 시드(0003)와 Natural Earth GeoJSON의 ISO 코드 정합성 검증
// worldmonitor의 ISO 매핑 접근을 참고 — 분기 갱신 시 국가 코드 불일치 감지
// 사용: npx tsx scripts/verify-country-codes.ts
import { readFileSync } from "node:fs";
import { join } from "node:path";

const root = join(import.meta.dirname, "..");
const seed = readFileSync(join(root, "supabase", "migrations", "0003_countries_seed.sql"), "utf-8");
const geo = JSON.parse(
  readFileSync(join(root, "public", "data", "ne_110m_admin_0_countries.geojson"), "utf-8")
) as {
  features: Array<{
    properties?: { ISO_A2?: string; ISO_A3?: string; ISO_N3?: string; ADMIN?: string };
  }>;
};

// 시드에서 (code, code3, numeric_code) 파싱 — insert into public.countries (...) values 라인의 첫 블록
const seedMap = new Map<string, { code3: string; numeric: number }>();
for (const m of seed.matchAll(/\(\s*'([A-Z]{2})'\s*,\s*'([A-Z]{3})'\s*,\s*(\d+)\s*,/g)) {
  seedMap.set(m[1], { code3: m[2], numeric: parseInt(m[3], 10) });
}

// GeoJSON 인덱스
const geoMap = new Map<string, { code3: string; numeric: string; name: string }>();
for (const f of geo.features) {
  const p = f.properties;
  const code = p?.ISO_A2?.trim().toUpperCase();
  if (!code || !p?.ISO_A3 || !p?.ISO_N3) continue;
  geoMap.set(code, {
    code3: p.ISO_A3.trim().toUpperCase(),
    numeric: p.ISO_N3.trim(),
    name: p.ADMIN ?? "",
  });
}

let issues = 0;
let missingInGeo = 0;
for (const [code, seedEntry] of seedMap) {
  const geoEntry = geoMap.get(code);
  if (!geoEntry) {
    // 110m 해상도는 소국(도시국가, 소도서국)을 포함하지 않음 — 정보성만
    missingInGeo++;
    continue;
  }
  if (seedEntry.code3 !== geoEntry.code3) {
    console.log(`⚠️  ${code}: code3 불일치 — 시드=${seedEntry.code3}, GeoJSON=${geoEntry.code3}`);
    issues++;
  }
  if (seedEntry.numeric !== parseInt(geoEntry.numeric, 10)) {
    console.log(`⚠️  ${code}: numeric 불일치 — 시드=${seedEntry.numeric}, GeoJSON=${geoEntry.numeric}`);
    issues++;
  }
}

// GeoJSON에 있는데 시드에 없는 국가 (누락 후보)
for (const [code, g] of geoMap) {
  if (!seedMap.has(code) && code.length === 2 && /^[A-Z]{2}$/.test(code)) {
    // 소규모 도서국 등 의도적 제외 가능 — 정보성 출력만
    console.log(`ℹ️  ${code} (${g.name}): 시드에 없음`);
  }
}

console.log(
  `\n결과: 시드 ${seedMap.size}개국, GeoJSON ${geoMap.size}개국, ` +
  `실제 불일치 ${issues}건, GeoJSON 미포함(소국) ${missingInGeo}건`
);
if (issues > 0) process.exit(1);
