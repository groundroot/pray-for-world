// scripts/country-data — 위키데이터/위키백과 국가 정보 수집
//
// 사용: npx tsx src/fetch-wikipedia.ts
// 산출물: output/countries.jsonl, output/details.jsonl, output/geo.jsonl
//
// 데이터 출처:
// - 위키데이터 SPARQL (구조화 속성) — CC0
// - 위키백과 REST API summary (국가 개요) — CC BY-SA
// - Natural Earth GeoJSON (국가 경계) — 퍼블릭 도메인
//
// ── 이전 버전에서 고친 것 ──
// 1) 위키백과 개요를 humanRightsNote에 넣고 있었다. 그 필드는 스키마 주석대로
//    "인권 상황 요약 (에디터 검토 필수)"이므로 일반 개요를 담으면 UI에서
//    국가 소개가 인권 항목으로 표시된다. 개요는 description으로 옮기고
//    humanRightsNote는 사람이 쓸 자리로 비워 둔다.
// 2) 대상이 30개국으로 하드코딩돼 있었다. DB의 published 국가 전체를 대상으로 한다.
// 3) 통화 코드·위키백과 문서명이 손으로 만든 표에 의존했다. 위키데이터에서
//    ISO 4217 코드(P498)와 enwiki 사이트링크를 직접 가져와 표를 없앤다.
// 4) 정치체제·국가원수·공용어·기대수명·GDP·HDI가 전부 null이었다. 위키데이터에 있는
//    값을 실제로 채운다.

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

const UA = "PrayForWorld/0.1 (content pipeline; contact via repo)";
const SPARQL_ENDPOINT = "https://query.wikidata.org/sparql";
/** 한 쿼리에 넣는 국가 수. 너무 크면 위키데이터가 타임아웃한다. */
const CHUNK = 40;

// ============================================================
// 1. 대상 국가 — DB의 published 국가 전체
//    (환경변수 없으면 Natural Earth 파일에서 ISO2를 뽑아 대체)
// ============================================================
async function loadTargetCodes(): Promise<string[]> {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

  if (url && key) {
    const res = await fetch(
      `${url}/rest/v1/countries?select=code&status=eq.published&limit=1000`,
      { headers: { apikey: key, Authorization: `Bearer ${key}` } }
    );
    if (res.ok) {
      const rows = (await res.json()) as Array<{ code: string }>;
      const codes = rows.map((r) => r.code.toUpperCase()).sort();
      if (codes.length > 0) return codes;
    }
    console.warn("[target] DB 조회 실패 — GeoJSON으로 대체");
  }

  // 대체 경로: Natural Earth에서 ISO2 추출
  const geoPath = join(__dirname, "..", "data", "ne_110m_admin_0_countries.geojson");
  if (!existsSync(geoPath)) {
    throw new Error("대상 국가를 정할 수 없다 — DB 접속 정보 또는 Natural Earth 파일이 필요하다");
  }
  const raw = JSON.parse(readFileSync(geoPath, "utf-8")) as {
    features?: Array<{ properties?: { ISO_A2?: string } }>;
  };
  return [
    ...new Set(
      (raw.features ?? [])
        .map((f) => (f.properties?.ISO_A2 ?? "").toUpperCase())
        .filter((c) => /^[A-Z]{2}$/.test(c))
    ),
  ].sort();
}

// ============================================================
// 2. 위키데이터 SPARQL
// ============================================================
interface Binding {
  [k: string]: { value: string } | undefined;
}

/**
 * SPARQL 실행. 위키데이터는 부하에 따라 502/429를 돌려주므로 재시도가 필요하다.
 * 한 묶음이 조용히 실패하면 그 국가들이 통째로 누락된다 (실제로 겪었다).
 */
async function sparql(query: string, attempt = 1): Promise<Binding[]> {
  const MAX = 4;
  try {
    const res = await fetch(SPARQL_ENDPOINT, {
      method: "POST",
      headers: {
        "Content-Type": "application/x-www-form-urlencoded",
        Accept: "application/sparql-results+json",
        "User-Agent": UA,
      },
      body: new URLSearchParams({ query }),
    });
    if (res.ok) {
      const json = (await res.json()) as { results?: { bindings?: Binding[] } };
      return json.results?.bindings ?? [];
    }
    if (attempt >= MAX) {
      console.warn(`[sparql] ${res.status} — ${MAX}회 실패, 이 묶음 포기`);
      return [];
    }
    const wait = 2000 * 2 ** (attempt - 1); // 2s → 4s → 8s
    console.warn(`[sparql] ${res.status} — ${wait / 1000}s 후 재시도 (${attempt}/${MAX})`);
    await new Promise((r) => setTimeout(r, wait));
    return sparql(query, attempt + 1);
  } catch (err) {
    if (attempt >= MAX) {
      console.warn(`[sparql] 네트워크 오류 — 포기: ${String(err).slice(0, 80)}`);
      return [];
    }
    await new Promise((r) => setTimeout(r, 2000 * 2 ** (attempt - 1)));
    return sparql(query, attempt + 1);
  }
}

const v = (b: Binding, k: string): string | null => b[k]?.value ?? null;
const num = (b: Binding, k: string): number | null => {
  const s = v(b, k);
  if (s === null) return null;
  const n = Number(s);
  return Number.isFinite(n) ? n : null;
};

/**
 * 핵심 팩트 + enwiki 문서명.
 *
 * 위키데이터 속성은 대부분 다중값이다. 그냥 SELECT하면 행이 곱해지고 임의의 값이 남는다
 * (미국 시간대가 "UTC−12:00"으로, 콩고가 IANA 대신 "UTC+01:00"으로 들어갔다).
 * GROUP BY로 묶고 후보를 전부 받아 JS에서 형식 우선순위로 고른다.
 */
function coreQuery(codes: string[]): string {
  return `
SELECT ?code
  (SAMPLE(?area) AS ?areaV)
  (MAX(?population) AS ?populationV)
  (SAMPLE(?callingCode) AS ?callingCodeV)
  (SAMPLE(?currencyIso) AS ?currencyIsoV)
  (GROUP_CONCAT(DISTINCT ?tzName; separator="|") AS ?timezones)
  (SAMPLE(?capitalName) AS ?capitalV)
  (SAMPLE(?driveName) AS ?driveV)
  (GROUP_CONCAT(DISTINCT ?tldName; separator="|") AS ?tlds)
  (SAMPLE(?article) AS ?articleV)
WHERE {
  VALUES ?code { ${codes.map((c) => `"${c}"`).join(" ")} }
  ?country wdt:P297 ?code .
  OPTIONAL { ?country wdt:P2046 ?area . }
  OPTIONAL { ?country wdt:P1082 ?population . }
  OPTIONAL { ?country wdt:P474 ?callingCode . }
  OPTIONAL { ?country wdt:P38 ?currency . ?currency wdt:P498 ?currencyIso . }
  OPTIONAL { ?country wdt:P421 ?tz . ?tz rdfs:label ?tzName . FILTER(lang(?tzName)="en") }
  OPTIONAL { ?country wdt:P36 ?capital . ?capital rdfs:label ?capitalName . FILTER(lang(?capitalName)="en") }
  OPTIONAL { ?country wdt:P1622 ?drive . ?drive rdfs:label ?driveName . FILTER(lang(?driveName)="en") }
  OPTIONAL { ?country wdt:P78 ?tld . ?tld rdfs:label ?tldName . FILTER(lang(?tldName)="en") }
  OPTIONAL { ?article schema:about ?country ; schema:isPartOf <https://en.wikipedia.org/> . }
}
GROUP BY ?code`;
}

/**
 * 상세 지표.
 *
 * · 국가원수(P35)는 전임자까지 나온다 → 종료일(P582)이 없는 진술만 남긴다
 * · 공용어(P37)는 여러 개가 정답이다 → 임의로 하나 고르지 않고 전부 이어붙인다
 * · 건국일(P571)은 여러 값이 있어 가장 이른 값을 취한다
 * · 기대수명·GDP는 연도별 값이 쌓여 있어 최신(최댓값 근사)을 취한다
 */
function detailQuery(codes: string[]): string {
  return `
SELECT ?code
  (SAMPLE(?govName) AS ?governmentV)
  (SAMPLE(?hosName) AS ?headOfStateV)
  (GROUP_CONCAT(DISTINCT ?langName; separator=", ") AS ?languages)
  (MIN(?inception) AS ?inceptionV)
  (MAX(?gdp) AS ?gdpV)
  (MAX(?gdpPc) AS ?gdpPcV)
  (MAX(?life) AS ?lifeV)
WHERE {
  VALUES ?code { ${codes.map((c) => `"${c}"`).join(" ")} }
  ?country wdt:P297 ?code .
  OPTIONAL { ?country wdt:P122 ?gov . ?gov rdfs:label ?govName . FILTER(lang(?govName)="en") }
  OPTIONAL {
    ?country p:P35 ?hosStmt .
    ?hosStmt ps:P35 ?hos .
    FILTER NOT EXISTS { ?hosStmt pq:P582 ?hosEnd }
    ?hos rdfs:label ?hosName . FILTER(lang(?hosName)="en")
  }
  OPTIONAL { ?country wdt:P37 ?lang . ?lang rdfs:label ?langName . FILTER(lang(?langName)="en") }
  OPTIONAL { ?country wdt:P571 ?inception . }
  OPTIONAL { ?country wdt:P2131 ?gdp . }
  OPTIONAL { ?country wdt:P2132 ?gdpPc . }
  OPTIONAL { ?country wdt:P2250 ?life . }
}
GROUP BY ?code`;
}

// IANA 시간대(Asia/Seoul) 우선 — "UTC+09:00" 같은 값은 fallback
const isIana = (s: string) => /^[A-Za-z_]+(\/[A-Za-z_+-]+)+$/.test(s) && !s.startsWith("UTC");
// ASCII TLD(.kr) 우선 — 유니코드 TLD(.한국)는 fallback
const isAsciiTld = (s: string) => /^\.\w+$/.test(s);

interface Collected {
  facts: Map<string, RawCountryFact>;
  /** enwiki 문서명 (개요 조회용) */
  titles: Map<string, string>;
  details: Map<string, RawCountryDetail>;
}

async function collectWikidata(codes: string[]): Promise<Collected> {
  const facts = new Map<string, RawCountryFact>();
  const titles = new Map<string, string>();
  const details = new Map<string, RawCountryDetail>();
  const year = new Date().getFullYear();

  for (let i = 0; i < codes.length; i += CHUNK) {
    const chunk = codes.slice(i, i + CHUNK);
    console.log(`[wikidata] ${i + 1}–${i + chunk.length} / ${codes.length}`);

    for (const b of await sparql(coreQuery(chunk))) {
      const code = v(b, "code");
      if (!code) continue;

      // 후보 목록에서 형식 우선순위로 고른다 (IANA 시간대, ASCII TLD)
      const pick = (raw: string | null, prefer: (s: string) => boolean): string | null => {
        const list = (raw ?? "").split("|").map((x) => x.trim()).filter(Boolean);
        return list.find(prefer) ?? list[0] ?? null;
      };

      /**
       * 시간대는 형식이 맞는 값만 받는다.
       * 그냥 첫 값을 쓰면 위키데이터 라벨이 그대로 새어 들어온다
       * (아르헨티나가 "time in Argentina"로 들어왔다).
       */
      const pickTimezone = (raw: string | null): string | null => {
        const list = (raw ?? "").split("|").map((x) => x.trim()).filter(Boolean);
        return list.find(isIana) ?? list.find((x) => /^UTC[+−-]/.test(x)) ?? null;
      };

      const drive = v(b, "driveV")?.toLowerCase();

      facts.set(code, {
        code,
        wikidataId: null,
        areaKm2: num(b, "areaV"),
        population: num(b, "populationV"),
        callingCode: v(b, "callingCodeV"),
        currencyCode: v(b, "currencyIsoV"),
        timezone: pickTimezone(v(b, "timezones")),
        capital: v(b, "capitalV"),
        driveSide: drive === "left" ? "left" : drive === "right" ? "right" : null,
        internetTld: pick(v(b, "tlds"), isAsciiTld),
      });

      const article = v(b, "articleV");
      if (article) {
        titles.set(code, decodeURIComponent(article.split("/wiki/")[1] ?? ""));
      }
    }

    for (const b of await sparql(detailQuery(chunk))) {
      const code = v(b, "code");
      if (!code) continue;

      // 공용어는 여러 개가 정답이다. 자르지 않는다 —
      // GROUP_CONCAT은 알파벳순이라 상위 N개로 자르면 주요 언어가 탈락한다
      // (미국에서 English가, 아프가니스탄에서 Pashto/Dari가 빠졌다).
      const languages = (v(b, "languages") ?? "")
        .split(", ")
        .map((x) => x.trim())
        .filter(Boolean);

      details.set(code, {
        code,
        governmentType: v(b, "governmentV"),
        headOfState: v(b, "headOfStateV"),
        // 건국일은 위키데이터에서 신뢰할 수 없다. P571에 여러 값이 쌓여 있어
        // MIN을 취하면 아프가니스탄이 1709년(호타크 왕조)이 되고 미국이 1784년이 된다.
        // 그럴듯하게 틀린 날짜를 넣는 대신 비워 두고 에디터가 채우게 한다.
        independence: null,
        gdpNominalUsd: num(b, "gdpV"),
        gdpPerCapitaUsd: num(b, "gdpPcV"),
        currencyName: null,
        officialLanguage: languages.length ? languages.join(", ") : null,
        literacyRate: null, // 위키데이터 커버리지가 낮아 비워 둔다
        lifeExpectancy: num(b, "lifeV"),
        hdiRank: null, // P1081은 지수값이지 순위가 아니다 — 혼동 방지로 비움
        // 인권 요약은 사람이 쓴다. 자동 수집한 일반 개요를 여기 넣으면 오해를 만든다.
        humanRightsNote: null,
        referenceYear: year,
      });
    }
  }

  return { facts, titles, details };
}

// ============================================================
// 3. 위키백과 개요 — 국가 설명(description)용
// ============================================================
interface WikiSummary {
  extract?: string;
}

/** code → 국가 개요 (description). 실패는 조용히 건너뛴다. */
async function collectSummaries(titles: Map<string, string>): Promise<Map<string, string>> {
  const out = new Map<string, string>();
  let done = 0;

  for (const [code, title] of titles) {
    if (!title) continue;
    const url = `https://en.wikipedia.org/api/rest_v1/page/summary/${encodeURIComponent(title)}`;
    try {
      const res = await fetch(url, { headers: { "User-Agent": UA } });
      if (res.ok) {
        const data = (await res.json()) as WikiSummary;
        const text = data.extract?.trim();
        if (text) out.set(code, text.slice(0, 800));
      }
    } catch {
      // 개별 실패는 무시 — 나머지 국가 수집을 막지 않는다
    }
    if (++done % 25 === 0) console.log(`[wikipedia] ${done} / ${titles.size}`);
    await new Promise((r) => setTimeout(r, 120)); // 부하 방지
  }
  return out;
}

// ============================================================
// 4. GeoJSON — Natural Earth 파일에서 국가별 분리
// ============================================================
function extractGeoFeatures(codes: Set<string>): Map<string, RawGeoFeature> {
  const geoPath = join(__dirname, "..", "data", "ne_110m_admin_0_countries.geojson");
  if (!existsSync(geoPath)) {
    console.warn("[geo] Natural Earth 파일 없음 — 지도 데이터 생략");
    return new Map();
  }
  const raw = JSON.parse(readFileSync(geoPath, "utf-8")) as {
    features?: Array<{ properties?: { ISO_A2?: string }; geometry?: unknown }>;
  };
  const out = new Map<string, RawGeoFeature>();
  for (const f of raw.features ?? []) {
    const code = (f.properties?.ISO_A2 ?? "").toUpperCase();
    if (codes.has(code) && f.geometry) {
      out.set(code, { code, geojson: f as unknown as Record<string, unknown> });
    }
  }
  return out;
}

// ============================================================
// 5. 메인
// ============================================================
async function main() {
  const codes = await loadTargetCodes();
  console.log(`[start] ${codes.length}개 국가 수집 시작`);

  const { facts, titles, details } = await collectWikidata(codes);
  console.log(`[wikidata] 팩트 ${facts.size} · 문서명 ${titles.size} · 상세 ${details.size}`);

  const summaries = await collectSummaries(titles);
  console.log(`[wikipedia] 개요 ${summaries.size}개 수집`);

  const geo = extractGeoFeatures(new Set(codes));
  console.log(`[geo] ${geo.size}개 국가 경계 수집`);

  const write = (name: string, lines: string[]) =>
    writeFileSync(join(OUTPUT_DIR, name), lines.join("\n") + "\n");

  write(
    "countries.jsonl",
    codes.filter((c) => facts.has(c)).map((c) => JSON.stringify(facts.get(c)))
  );
  write(
    "details.jsonl",
    codes.filter((c) => details.has(c)).map((c) => JSON.stringify(details.get(c)))
  );
  write(
    "descriptions.jsonl",
    [...summaries].map(([code, description]) => JSON.stringify({ code, description }))
  );
  write("geo.jsonl", [...geo.values()].map((g) => JSON.stringify(g)));

  // 커버리지 요약 — 무엇이 실제로 채워졌는지 눈으로 확인할 수 있게
  const filled = (pick: (d: RawCountryDetail) => unknown) =>
    [...details.values()].filter((d) => pick(d) !== null && pick(d) !== undefined).length;
  console.log("\n[커버리지]");
  console.log(`  정치체제      ${filled((d) => d.governmentType)} / ${details.size}`);
  console.log(`  국가원수      ${filled((d) => d.headOfState)} / ${details.size}`);
  console.log(`  공용어        ${filled((d) => d.officialLanguage)} / ${details.size}`);
  console.log(`  기대수명      ${filled((d) => d.lifeExpectancy)} / ${details.size}`);
  console.log(`  GDP           ${filled((d) => d.gdpNominalUsd)} / ${details.size}`);
  console.log(`  건국일        ${filled((d) => d.independence)} / ${details.size}`);
  console.log(`  개요          ${summaries.size} / ${codes.length}`);
  console.log("\n[done] output/ 에 산출물 저장 완료");
}

main().catch((err) => {
  console.error("[fatal]", err);
  process.exit(1);
});
