import { sunSubPoint, moonSubPoint } from "../src/components/globe/celestial.ts";

const cases = [
  { label: "2026 하지 (6/21 12:00Z)", d: "2026-06-21T12:00:00Z", expLat: 23.4, tolLat: 0.4 },
  { label: "2026 동지 (12/21 12:00Z)", d: "2026-12-21T12:00:00Z", expLat: -23.4, tolLat: 0.4 },
  { label: "2026 춘분 (3/20 12:00Z)", d: "2026-03-20T12:00:00Z", expLat: 0.0, tolLat: 0.5 },
];

let fail = 0;
for (const c of cases) {
  const s = sunSubPoint(new Date(c.d));
  const okLat = Math.abs(s.lat - c.expLat) <= c.tolLat;
  // 12:00 UTC의 태양직하 경도는 균시차 범위(±4도) 안에서 0에 가까워야 한다
  const okLng = Math.abs(s.lng) <= 4.5;
  if (!okLat || !okLng) fail++;
  console.log(
    `${okLat && okLng ? "PASS" : "FAIL"}  ${c.label}  lat=${s.lat.toFixed(2)} (기대 ${c.expLat}±${c.tolLat})  lng=${s.lng.toFixed(2)} (기대 |lng|<4.5)`
  );
}

// 하루 뒤 경도는 거의 같아야 한다 (태양은 하루에 한 바퀴)
const a = sunSubPoint(new Date("2026-08-17T00:00:00Z"));
const b = sunSubPoint(new Date("2026-08-18T00:00:00Z"));
const drift = Math.abs(a.lng - b.lng);
console.log(`${drift < 1.5 ? "PASS" : "FAIL"}  24시간 후 경도 표류 ${drift.toFixed(2)}도 (기대 <1.5)`);
if (drift >= 1.5) fail++;

// 6시간마다 경도가 약 90도씩 서쪽으로
const t0 = sunSubPoint(new Date("2026-08-17T00:00:00Z")).lng;
const t6 = sunSubPoint(new Date("2026-08-17T06:00:00Z")).lng;
let delta = t0 - t6; if (delta < 0) delta += 360;
console.log(`${Math.abs(delta - 90) < 2 ? "PASS" : "FAIL"}  6시간당 경도 이동 ${delta.toFixed(2)}도 (기대 90±2)`);
if (Math.abs(delta - 90) >= 2) fail++;

// 달 위상: 2026-08-17 근처 삭/망 확인용 출력
const m = moonSubPoint(new Date("2026-08-17T12:00:00Z"));
console.log(`INFO  달 lat=${m.lat.toFixed(2)} lng=${m.lng.toFixed(2)} phase=${m.phase.toFixed(3)}`);

process.exit(fail ? 1 : 0);
