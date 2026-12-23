// build-maps — 국가 지도·세계 지도·국기의 벡터 자산을 만든다.
//
// 출처: world-atlas(Natural Earth, 퍼블릭 도메인), country-flag-icons(MIT), 국가 목록은 0003 시드
// 출력:
//   public/maps/{code}.svg        국가 윤곽 (지도 위에 겹치거나 CSS mask로 쓴다)
//   public/flags/{code}.svg       국기 (이모지 국기는 Windows에서 글자로 나온다)
//   src/lib/geo/world-map.json    세계 지도 경로 (Equal Earth 도법)
//   src/lib/geo/capitals.json     국가 지도에서 수도의 위치 (%)
//   <tmp>/pfw-maps.json           render-maps.py에 넘길 투영 정보
//
// 사용: node scripts/build-maps.mjs && python3 scripts/render-maps.py <BlackMarble_2016_3km.jpg>
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { createRequire } from "node:module";
import {
  geoArea,
  geoAzimuthalEqualArea,
  geoCentroid,
  geoDistance,
  geoEqualEarth,
  geoPath,
} from "d3-geo";
import { feature } from "topojson-client";

const require = createRequire(import.meta.url);
const root = path.resolve(import.meta.dirname, "..");
const load = (res) => {
  const topo = require(`world-atlas/countries-${res}.json`);
  return feature(topo, topo.objects.countries).features;
};
const [f110, f50, f10] = ["110m", "50m", "10m"].map(load);
const byId = (list) => new Map(list.filter((f) => f.id).map((f) => [String(f.id), f]));
const [m110, m50, m10] = [f110, f50, f10].map(byId);

const seed = fs.readFileSync(path.join(root, "supabase/migrations/0003_countries_seed.sql"), "utf8");
const countries = [...seed.matchAll(/\('([A-Z]{2})',\s*'[A-Z]{3}',\s*(\d+)/g)].map((m) => ({
  code: m[1],
  id: m[2].padStart(3, "0"),
}));
const cities = JSON.parse(fs.readFileSync(path.join(root, "public/data/cities.json"), "utf8"));

const out = (p) => {
  const full = path.join(root, p);
  fs.mkdirSync(path.dirname(full), { recursive: true });
  return full;
};

// ── 국가별 지도 ────────────────────────────────────────────────────────────
const W = 1400;
const H = 880;
const DEG = Math.PI / 180;
const polysOf = (f) =>
  f.geometry.type === "Polygon" ? [f.geometry.coordinates] : f.geometry.coordinates;
const asFeature = (polys) => ({
  type: "Feature",
  geometry: { type: "MultiPolygon", coordinates: polys },
});

const frames = {};
const capitals = {};
for (const { code, id } of countries) {
  let f = m50.get(id);
  // 아주 작은 나라는 1:1000만 자료를 써야 섬의 모양이 남는다
  if (!f || geoArea(f) < 2e-5) f = m10.get(id);

  const parts = polysOf(f)
    .map((c) => {
      const p = { type: "Polygon", coordinates: c };
      return { c, area: geoArea(p), center: geoCentroid(p) };
    })
    .sort((a, b) => b.area - a.area);
  const main = parts[0];
  const reach = Math.max(...main.c[0].map((pt) => geoDistance(pt, main.center)));
  // 멀리 떨어진 해외 영토 때문에 본토가 콩알만 해지지 않도록 화면에 맞출 조각만 고른다
  const focus = parts.filter(
    (p) =>
      p.area >= main.area * 0.22 ||
      geoDistance(p.center, main.center) < Math.max(reach * 1.3, 4 * DEG)
  );
  const fit = asFeature(focus.map((p) => p.c));
  const [lng, lat] = geoCentroid(fit);

  const projection = geoAzimuthalEqualArea().rotate([-lng, -lat]).translate([W / 2, H / 2]).precision(0.1);
  projection.fitExtent([[W * 0.24, H * 0.17], [W * 0.76, H * 0.83]], fit);
  // 위성 자료 해상도(3km)를 넘겨 확대하지 않는다
  projection.scale(Math.min(projection.scale(), H / (7 * DEG)));
  const [tx, ty] = projection.translate();
  projection.clipExtent([[-40, -40], [W + 40, H + 40]]);

  const path2d = geoPath(projection).digits(1);
  const d = path2d(f);
  // 바티칸·투발루처럼 점으로만 보이는 나라에는 위치를 알리는 고리를 두른다
  const [[bx0, by0], [bx1, by1]] = path2d.bounds({ type: "Polygon", coordinates: main.c });
  const ring =
    Math.max(bx1 - bx0, by1 - by0) < 26
      ? `<circle cx="${((bx0 + bx1) / 2).toFixed(1)}" cy="${((by0 + by1) / 2).toFixed(1)}" r="30" fill="none" stroke="#C6E0F5" stroke-opacity=".75" stroke-width="1.5"/>`
      : "";
  fs.writeFileSync(
    out(`public/maps/${code.toLowerCase()}.svg`),
    `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}"><path d="${d}" fill="#A9CBE8" fill-opacity=".07" stroke="#C6E0F5" stroke-width="1.5" stroke-linejoin="round" vector-effect="non-scaling-stroke"/>${ring}</svg>`
  );
  // 기도 화면에서 단독으로 쓰는 윤곽 — 여백 없이 국가만 담는다
  const shape = geoPath(projection.clipExtent(null)).digits(1);
  const [[x0, y0], [x1, y1]] = shape.bounds(fit);
  const pad = Math.max(x1 - x0, y1 - y0) * 0.04 + 2;
  const box = [x0 - pad, y0 - pad, x1 - x0 + pad * 2, y1 - y0 + pad * 2].map((n) => n.toFixed(1));
  fs.writeFileSync(
    out(`public/maps/shape-${code.toLowerCase()}.svg`),
    `<svg xmlns="http://www.w3.org/2000/svg" viewBox="${box.join(" ")}"><path d="${shape(fit)}"/></svg>`
  );

  const cap = cities.find((c) => c.c === code && c.cap);
  if (cap) {
    const [x, y] = projection([cap.x, cap.y]);
    if (x > 0 && x < W && y > 0 && y < H)
      capitals[code] = [+((x / W) * 100).toFixed(2), +((y / H) * 100).toFixed(2)];
  }
  frames[code] = { lng, lat, k: projection.scale(), tx, ty, mask: d };

  fs.copyFileSync(
    path.join(root, `node_modules/country-flag-icons/3x2/${code}.svg`),
    out(`public/flags/${code.toLowerCase()}.svg`)
  );
}
fs.writeFileSync(out("src/lib/geo/capitals.json"), JSON.stringify(capitals));

// 이웃 국경선 — 래스터에 옅게 굽는다
const borders = f50.map((f) => polysOf(f).flat());

// ── 세계 지도 ──────────────────────────────────────────────────────────────
const WW = 1200;
const world = geoEqualEarth().scale(WW / 5.42).translate([WW / 2, 0]).precision(0.2);
const top = world([0, 84])[1];
const bottom = world([0, -57])[1];
const WH = Math.round(bottom - top);
world.translate([WW / 2, -top]);
const worldPath = geoPath(world).digits(1);
const shapes = countries.map(({ code, id }) => {
  const f = m110.get(id);
  // 기도 wire가 닿는 자리. 해외 영토에 끌려가지 않게 가장 큰 조각의 중심을 쓴다
  const main = polysOf(f ?? m50.get(id) ?? m10.get(id))
    .map((coordinates) => ({ type: "Polygon", coordinates }))
    .reduce((a, b) => (geoArea(b) > geoArea(a) ? b : a));
  const [lng, lat] = geoCentroid(main);
  const [x, y] = world([lng, lat]);
  // 1:1.1억 자료에 없는 작은 나라는 윤곽(d)이 없어 점으로 찍는다
  return { code, x: +x.toFixed(1), y: +y.toFixed(1), lng: +lng.toFixed(2), lat: +lat.toFixed(2), ...(f && { d: worldPath(f) }) };
});
fs.writeFileSync(out("src/lib/geo/world-map.json"), JSON.stringify({ width: WW, height: WH, shapes }));

fs.writeFileSync(
  path.join(os.tmpdir(), "pfw-maps.json"),
  JSON.stringify({ W, H, frames, borders, world: {
    W: WW,
    H: WH,
    k: world.scale(),
    top,
    // 목록에 없는 그린란드 등도 땅으로는 보여야 한다
    land: f110.filter((f) => f.id !== "010").map((f) => worldPath(f)),
  } })
);
const kb = (dir) =>
  Math.round(fs.readdirSync(path.join(root, dir)).reduce((s, n) => s + fs.statSync(path.join(root, dir, n)).size, 0) / 1024);
console.log(countries.length, "countries · capitals", Object.keys(capitals).length, "· maps", kb("public/maps"), "KB · flags", kb("public/flags"), "KB · world", WW, "x", WH);
