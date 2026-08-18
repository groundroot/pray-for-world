// build-cities — Natural Earth populated places → public/data/cities.json
//
// 출처: Natural Earth ne_10m_populated_places_simple (퍼블릭 도메인)
//       public/data/ne_110m_admin_0_countries.geojson과 같은 데이터셋 계열
//
// 원본은 7,342개 지점 · 4.7MB라 그대로 클라이언트에 보낼 수 없다.
// 선정 기준:
//   · 인구(pop_max) 100만 이상  — 한국 기준 광역시가 전부 포함된다
//     (울산 1,061,000 / 광주 1,440,000 / 대전 1,468,000이 하한 부근)
//   · 국가 수도는 인구와 무관하게 포함 — 소국 수도가 통째로 빠지는 것을 막는다
//
// 실행: node scripts/build-cities.mjs
import { writeFile } from "node:fs/promises";
import path from "node:path";

const SOURCE =
  "https://raw.githubusercontent.com/nvkelso/natural-earth-vector/master/geojson/ne_10m_populated_places_simple.geojson";
const MIN_POPULATION = 1_000_000;
const OUT = path.join(process.cwd(), "public", "data", "cities.json");

const res = await fetch(SOURCE);
if (!res.ok) throw new Error(`Natural Earth 다운로드 실패: ${res.status}`);
const { features } = await res.json();

const cities = features
  .filter((f) => f.properties.pop_max >= MIN_POPULATION || f.properties.adm0cap === 1)
  .map(({ properties: p }) => ({
    n: p.name,
    // 좌표는 소수 3자리면 약 110m 정밀도 — 지구본 표시에는 과할 정도로 충분하다
    y: +p.latitude.toFixed(3),
    x: +p.longitude.toFixed(3),
    p: p.pop_max,
    c: p.iso_a2 || null,
    ...(p.adm0cap === 1 ? { cap: 1 } : {}),
  }))
  // 큰 도시가 먼저 그려지도록 정렬 (겹칠 때 큰 쪽이 위로)
  .sort((a, b) => b.p - a.p);

await writeFile(OUT, JSON.stringify(cities));
console.log(`${cities.length}개 도시 → ${OUT}`);
