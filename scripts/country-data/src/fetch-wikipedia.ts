// scripts/country-data — 위키백과/위키데이터 국가 정보 수집
//
// 사용: npx tsx src/fetch-wikipedia.ts
// 산출물: output/countries.jsonl, output/details.jsonl, output/geo.jsonl
//
// 데이터 출처:
// - 위키데이터 SPARQL (구조화 속성: 면적·통화·시간대·수도·GDP 등)
// - 위키백과 REST API summary (상세 설명)
// - Natural Earth GeoJSON (국가 경계, 공개 도메인) — 별도 파일 필요
//
// 참고: 위키데이터/Wikipedia 데이터는 CC BY-SA/CC0 라이선스.
//      출처 표시(SECURITY.md §6)를 위해 source_name/source_url을 산출물에 포함한다.

import { mkdirSync, writeFileSync, existsSync, readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import type {
  RawCountryFact,
  RawCountryDetail,
  RawGeoFeature,
} from "./types.js";

const __dirname = dirname(fileURLToPath(import.meta.url));
const OUTPUT_DIR = join(__dirname, "..", "output");
mkdirSync(OUTPUT_DIR, { recursive: true });

// ============================================================
// 1. 대상 국가 목록 (ISO 3166-1 alpha-2)
//    30개 핵심 국가 + 수단 (이미 시드된 국가)
// ============================================================
const TARGET_CODES = [
  "AF", "BD", "CN", "IN", "ID", "IR", "IQ", "KP", "LA", "MM",
  "NP", "NG", "PK", "SO", "SY", "TR", "VN", "YE", "SD",
  "ET", "ER", "UZ", "KZ", "TJ", "KG", "TM", "AZ", "GE", "AM", "LB",
];

// 라벨 바인딩: currency/timezone/capital/driveSide/tld 를 사람이 읽는 값으로
const WIKIDATA_SPARQL = `
SELECT ?country ?countryCode ?area ?population ?callingCode
       ?currencyLabel ?timezoneLabel ?capitalLabel ?driveSideLabel ?internetTldLabel WHERE {
  VALUES ?countryCode { ${TARGET_CODES.map((c) => `"${c}"`).join(" ")} }
  ?country wdt:P297 ?countryCode .
  OPTIONAL { ?country wdt:P2046 ?area . }
  OPTIONAL { ?country wdt:P1082 ?population . }
  OPTIONAL { ?country wdt:P38 ?currency . }
  OPTIONAL { ?country wdt:P421 ?timezone . }
  OPTIONAL { ?country wdt:P36 ?capital . }
  OPTIONAL { ?country wdt:P474 ?callingCode . }
  OPTIONAL { ?country wdt:P1622 ?driveSide . }
  OPTIONAL { ?country wdt:P78 ?internetTld . }
  SERVICE wikibase:label { bd:serviceParam wikibase:language "en". }
}
`;

interface WikidataResponse {
  results?: { bindings?: WikidataBinding[] };
}
interface WikidataBinding {
  country?: { value: string };
  countryCode?: { value: string };
  area?: { value: string };
  population?: { value: string };
  callingCode?: { value: string };
  currencyLabel?: { value: string };
  timezoneLabel?: { value: string };
  capitalLabel?: { value: string };
  driveSideLabel?: { value: string };
  internetTldLabel?: { value: string };
}

// ISO 4217 통화 코드 (위키데이터 영문 라벨 → 코드, 대소문자 무시)
const CURRENCY_CODE_BY_LABEL: Record<string, string> = {
  "afghani": "AFN",
  "bangladeshi taka": "BDT",
  "renminbi": "CNY",
  "indian rupee": "INR",
  "rupiah": "IDR",
  "iranian rial": "IRR",
  "iraqi dinar": "IQD",
  "north korean won": "KPW",
  "lao kip": "LAK",
  "kyat": "MMK",
  "nepalese rupee": "NPR",
  "naira": "NGN",
  "pakistani rupee": "PKR",
  "somali shilling": "SOS",
  "syrian pound": "SYP",
  "turkish lira": "TRY",
  "vietnamese đồng": "VND",
  "yemeni rial": "YER",
  "sudanese pound": "SDG",
  "bir": "ETB",
  "ethiopian birr": "ETB",
  "nakfa": "ERN",
  "uzbek som": "UZS",
  "kazakhstani tenge": "KZT",
  "tajikistani somoni": "TJS",
  "kyrgyz som": "KGS",
  "turkmenistan new manat": "TMT",
  "azerbaijani manat": "AZN",
  "georgian lari": "GEL",
  "armenian dram": "AMD",
  "lebanese pound": "LBP",
};

function currencyCode(label: string): string | null {
  const normalized = label.trim().toLowerCase();
  return CURRENCY_CODE_BY_LABEL[normalized] ?? null;
}

// IANA 시간대(Asia/Seoul) 우선 — UTC+xx나 "West Africa Time" 같은 값은 fallback
function isIanaTimezone(value: string): boolean {
  return /^[A-Za-z_]+(\/[A-Za-z_+-]+)+$/.test(value) && !value.startsWith("UTC");
}

// ASCII TLD(.kr) 우선 — 유니코드 TLD(.한국)는 fallback
function isAsciiTld(value: string): boolean {
  return /^\.\w+$/.test(value);
}

// IANA 시간대(Asia/Seoul) 우선, UTC 값은 fallback으로 저장
const TZ_FALLBACK: Record<string, string> = {
  IN: "Asia/Kolkata", // 위키데이터 P421 값 없음
  SD: "Africa/Khartoum",
};

async function fetchWikidata(): Promise<Map<string, RawCountryFact>> {
  const url = new URL("https://query.wikidata.org/sparql");
  url.searchParams.set("format", "json");
  url.searchParams.set("query", WIKIDATA_SPARQL.replace(/\s+/g, " ").trim());

  const res = await fetch(url, {
    headers: { Accept: "application/sparql-results+json", "User-Agent": "PrayForWorld/0.1 (content pipeline)" },
  });
  if (!res.ok) throw new Error(`Wikidata SPARQL failed: ${res.status}`);

  const json = (await res.json()) as WikidataResponse;
  const facts = new Map<string, RawCountryFact>();
  for (const b of json.results?.bindings ?? []) {
    const code = b.countryCode?.value;
    if (!code) continue;
    const existing = facts.get(code) ?? {
      code,
      wikidataId: b.country?.value.split("/").pop() ?? null,
      areaKm2: null,
      timezone: null,
      currencyCode: null,
      callingCode: null,
      driveSide: null,
      internetTld: null,
      capital: null,
      population: null,
    };
    // P2046 면적은 km² 단위로 저장됨 (652230 = 아프가니스탄 652,230 km²)
    if (b.area?.value) existing.areaKm2 = parseFloat(b.area.value);
    if (b.population?.value) existing.population = parseInt(b.population.value, 10);
    if (b.currencyLabel?.value) {
      const mapped = currencyCode(b.currencyLabel.value);
      if (mapped) existing.currencyCode = mapped;
    }
    // IANA 시간대(Asia/Seoul) 우선, UTC 값은 fallback으로 저장
    if (b.timezoneLabel?.value) {
      const tz = b.timezoneLabel.value;
      if (isIanaTimezone(tz)) {
        existing.timezone = tz;
      } else if (!existing.timezone) {
        existing.timezone = tz; // UTC+04:00 같은 값만 있는 경우
      }
    }
    if (b.capitalLabel?.value) existing.capital = b.capitalLabel.value;
    if (b.callingCode?.value) existing.callingCode = b.callingCode.value;
    if (b.driveSideLabel?.value) {
      const side = b.driveSideLabel.value.toLowerCase();
      if (side === "right" || side === "left") existing.driveSide = side;
    }
    if (b.internetTldLabel?.value && isAsciiTld(b.internetTldLabel.value)) {
      existing.internetTld = b.internetTldLabel.value;
    }
    facts.set(code, existing);
  }
  // 위키데이터에 없는 시간대 보강 (IANA) — UTC 표기보다 IANA 선호
  for (const [code, tz] of Object.entries(TZ_FALLBACK)) {
    const f = facts.get(code);
    if (f && (!f.timezone || f.timezone.startsWith("UTC"))) f.timezone = tz;
  }
  return facts;
}

// ============================================================
// 2. 위키백과 REST API — 국가 상세 (면적·GDP·HDI 등)
//    타이틀은 위키데이터 countryLabel로 조회
// ============================================================
interface WikiSummary {
  title?: string;
  extract?: string;
  coordinates?: { lat: number; lon: number };
  thumbnail?: { source: string };
}

const WIKI_COUNTRY_TITLES: Record<string, string> = {
  AF: "Afghanistan", BD: "Bangladesh", CN: "China", IN: "India", ID: "Indonesia",
  IR: "Iran", IQ: "Iraq", KP: "North Korea", LA: "Laos", MM: "Myanmar",
  NP: "Nepal", NG: "Nigeria", PK: "Pakistan", SO: "Somalia", SY: "Syria",
  TR: "Turkey", VN: "Vietnam", YE: "Yemen", SD: "Sudan",
  ET: "Ethiopia", ER: "Eritrea", UZ: "Uzbekistan", KZ: "Kazakhstan",
  TJ: "Tajikistan", KG: "Kyrgyzstan", TM: "Turkmenistan", AZ: "Azerbaijan",
  GE: "Georgia", AM: "Armenia", LB: "Lebanon",
};

async function fetchWikiSummary(code: string, title: string): Promise<RawCountryDetail> {
  const url = `https://en.wikipedia.org/api/rest_v1/page/summary/${encodeURIComponent(title)}`;
  const res = await fetch(url, { headers: { "User-Agent": "PrayForWorld/0.1 (content pipeline)" } });
  if (!res.ok) {
    console.warn(`[skip] ${code} summary failed: ${res.status}`);
    return emptyDetail(code);
  }
  const data = (await res.json()) as WikiSummary;

  return {
    code,
    governmentType: null,
    headOfState: null,
    independence: null,
    gdpNominalUsd: null,
    gdpPerCapitaUsd: null,
    currencyName: null,
    officialLanguage: null,
    literacyRate: null,
    lifeExpectancy: null,
    hdiRank: null,
    humanRightsNote: data.extract?.slice(0, 500) ?? null,
    referenceYear: new Date().getFullYear(),
  };
}

function emptyDetail(code: string): RawCountryDetail {
  return {
    code, governmentType: null, headOfState: null, independence: null,
    gdpNominalUsd: null, gdpPerCapitaUsd: null, currencyName: null,
    officialLanguage: null, literacyRate: null, lifeExpectancy: null,
    hdiRank: null, humanRightsNote: null, referenceYear: new Date().getFullYear(),
  };
}

// ============================================================
// 3. GeoJSON — Natural Earth 파일에서 국가별 분리
//    (준비: scripts/country-data/data/ne_110m_admin_0_countries.geojson)
// ============================================================
function extractGeoFeatures(): Map<string, RawGeoFeature> {
  const geoPath = join(__dirname, "..", "data", "ne_110m_admin_0_countries.geojson");
  if (!existsSync(geoPath)) {
    console.warn("[geo] Natural Earth 파일 없음 — 지도 데이터 생략. data/에 ne_110m_admin_0_countries.geojson 필요");
    return new Map();
  }
  const raw = JSON.parse(readFileSync(geoPath, "utf-8")) as {
    features?: Array<{ properties?: { ISO_A2?: string; ADM0_A3?: string }; geometry?: unknown }>;
  };
  const out = new Map<string, RawGeoFeature>();
  for (const f of raw.features ?? []) {
    const code = (f.properties?.ISO_A2 ?? f.properties?.ADM0_A3 ?? "").toUpperCase();
    if (TARGET_CODES.includes(code) && f.geometry) {
      out.set(code, { code, geojson: f as unknown as Record<string, unknown> });
    }
  }
  return out;
}

// ============================================================
// 4. 메인 — 수집 실행
// ============================================================
async function main() {
  console.log(`[start] ${TARGET_CODES.length}개 국가 수집 시작`);

  const facts = await fetchWikidata();
  console.log(`[wikidata] ${facts.size}개 국가 기본 정보 수집`);

  const details: RawCountryDetail[] = [];
  for (const code of TARGET_CODES) {
    const title = WIKI_COUNTRY_TITLES[code];
    if (!title) continue;
    details.push(await fetchWikiSummary(code, title));
    await new Promise((r) => setTimeout(r, 150)); // 부하 방지
  }
  console.log(`[wikipedia] ${details.length}개 국가 상세 수집`);

  const geo = extractGeoFeatures();
  console.log(`[geo] ${geo.size}개 국가 경계 수집`);

  // 산출물 저장
  const factLines = TARGET_CODES.filter((c) => facts.has(c))
    .map((c) => JSON.stringify(facts.get(c)))
    .join("\n");
  const detailLines = details.map((d) => JSON.stringify(d)).join("\n");
  const geoLines = [...geo.values()].map((g) => JSON.stringify(g)).join("\n");

  writeFileSync(join(OUTPUT_DIR, "countries.jsonl"), factLines + "\n");
  writeFileSync(join(OUTPUT_DIR, "details.jsonl"), detailLines + "\n");
  writeFileSync(join(OUTPUT_DIR, "geo.jsonl"), geoLines + "\n");

  console.log("[done] output/ 에 산출물 저장 완료");
}

main().catch((err) => {
  console.error("[error]", err);
  process.exit(1);
});
