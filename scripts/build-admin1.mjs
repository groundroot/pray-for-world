// build-admin1 — Natural Earth admin-1(시도/주) 경계 → public/data/admin1.json
//
// 출처: Natural Earth ne_10m_admin_1_states_provinces (퍼블릭 도메인)
//       public/data/ne_110m_admin_0_countries.geojson과 같은 데이터셋 계열
//
// 왜 이 형태인가:
//  · 원본은 4,596개 폴리곤 · 정점 129만 · 40.7MB라 그대로 못 보낸다.
//  · mapshaper -innerlines로 **인접 구역이 공유하는 경계선만** 뽑는다.
//    국경/해안선은 이미 국가 레이어(GL-07)가 그리고 있어 중복이고,
//    공유 경계를 한 번만 그리면 정점이 47.5만 → 16.6만으로 준다.
//  · 단순화 35%: 한국 시도당 정점 약 100개. 이보다 낮추면 확대했을 때 각져 보인다
//    (3%는 시도당 10개라 완전히 깨졌다).
//  · 출력은 GeoJSON이 아니라 평평한 좌표 배열 [[lng,lat,lng,lat,…], …]이다.
//    같은 내용에서 파싱 비용과 용량을 더 줄인다.
//
// 실행: node scripts/build-admin1.mjs   (npx mapshaper를 내부에서 호출한다)
import { writeFile, mkdtemp, rm } from "node:fs/promises";
import { execFile } from "node:child_process";
import { promisify } from "node:util";
import { tmpdir } from "node:os";
import { readFile } from "node:fs/promises";
import path from "node:path";

const run = promisify(execFile);

const SOURCE =
  "https://raw.githubusercontent.com/nvkelso/natural-earth-vector/master/geojson/ne_10m_admin_1_states_provinces.geojson";
const SIMPLIFY = "35%";
const OUT = path.join(process.cwd(), "public", "data", "admin1.json");

const work = await mkdtemp(path.join(tmpdir(), "admin1-"));
try {
  console.log("[1/3] Natural Earth 내려받는 중…");
  const res = await fetch(SOURCE);
  if (!res.ok) throw new Error(`다운로드 실패: ${res.status}`);
  const raw = path.join(work, "src.geojson");
  await writeFile(raw, Buffer.from(await res.arrayBuffer()));

  console.log(`[2/3] 단순화 ${SIMPLIFY} + 내부 경계선 추출…`);
  const inner = path.join(work, "inner.json");
  await run("npx", [
    "-y", "mapshaper", raw,
    "-simplify", SIMPLIFY, "keep-shapes",
    "-innerlines",
    "-o", "format=geojson", "precision=0.0001", inner,
  ], { maxBuffer: 1 << 28 });

  console.log("[3/3] 평평한 좌표 배열로 변환…");
  const parsed = JSON.parse(await readFile(inner, "utf-8"));
  // -innerlines는 GeometryCollection(LineString/MultiLineString)을 준다
  const geoms = parsed.geometries ?? parsed.features?.map((f) => f.geometry) ?? [];
  const lines = [];
  for (const g of geoms) {
    if (!g) continue;
    const parts =
      g.type === "MultiLineString" ? g.coordinates : g.type === "LineString" ? [g.coordinates] : [];
    for (const part of parts) {
      if (part.length < 2) continue;
      const flat = [];
      for (const [lng, lat] of part) flat.push(lng, lat);
      lines.push(flat);
    }
  }

  await writeFile(OUT, JSON.stringify(lines));
  const vertices = lines.reduce((n, l) => n + l.length / 2, 0);
  console.log(`[done] ${OUT}`);
  console.log(`       선 ${lines.length.toLocaleString()}개 · 정점 ${vertices.toLocaleString()}개`);
} finally {
  await rm(work, { recursive: true, force: true });
}
