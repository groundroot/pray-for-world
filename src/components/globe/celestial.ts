// celestial — 실시간 태양·달 위치 계산
//
// 지구본의 낮/밤 경계선(terminator)은 태양직하점(subsolar point)에서 나온다.
// 그 지점의 위경도만 알면 밤낮 구분, 도시 불빛 노출, 달 배치가 전부 따라온다.
//
// 정밀도: 저정밀 천문 공식(Meeus 약식). 태양은 수 분 이내, 달은 약 0.3도 오차.
// 지구본 조명에는 과할 정도로 충분하고, 외부 의존성이 없다.

const RAD = Math.PI / 180;
const DEG = 180 / Math.PI;

/** 율리우스일 */
function julianDay(date: Date): number {
  return date.getTime() / 86400000 + 2440587.5;
}

/** J2000.0 기준 경과 일수 */
function daysSinceJ2000(date: Date): number {
  return julianDay(date) - 2451545.0;
}

/** 그리니치 평균 항성시(도) — 적경을 경도로 바꾸는 데 쓴다 */
function greenwichSiderealDeg(date: Date): number {
  const d = daysSinceJ2000(date);
  return (280.46061837 + 360.98564736629 * d) % 360;
}

export interface SubPoint {
  /** 천체가 머리 바로 위에 오는 지점 */
  lat: number;
  lng: number;
}

/**
 * 태양직하점. 이 지점이 정오이고, 반대편이 자정이다.
 * 위도는 계절(적위), 경도는 하루 회전을 나타낸다.
 */
export function sunSubPoint(date: Date): SubPoint {
  const d = daysSinceJ2000(date);

  const meanLongitude = (280.460 + 0.9856474 * d) % 360;
  const meanAnomaly = ((357.528 + 0.9856003 * d) % 360) * RAD;

  // 황도 좌표
  const eclipticLon =
    (meanLongitude + 1.915 * Math.sin(meanAnomaly) + 0.020 * Math.sin(2 * meanAnomaly)) * RAD;
  const obliquity = (23.439 - 0.0000004 * d) * RAD;

  const declination = Math.asin(Math.sin(obliquity) * Math.sin(eclipticLon));
  const rightAscension = Math.atan2(
    Math.cos(obliquity) * Math.sin(eclipticLon),
    Math.cos(eclipticLon)
  );

  return {
    lat: declination * DEG,
    lng: normalizeLng(rightAscension * DEG - greenwichSiderealDeg(date)),
  };
}

/**
 * 달의 지하점(sublunar point)과 위상.
 * phase 0 = 삭(신월), 0.5 = 망(보름달), 1 = 다시 삭.
 */
export function moonSubPoint(date: Date): SubPoint & { phase: number } {
  const d = daysSinceJ2000(date);

  const meanLongitude = (218.316 + 13.176396 * d) % 360;
  const meanAnomaly = ((134.963 + 13.064993 * d) % 360) * RAD;
  const meanDistance = ((93.272 + 13.229350 * d) % 360) * RAD;

  const eclipticLon = (meanLongitude + 6.289 * Math.sin(meanAnomaly)) * RAD;
  const eclipticLat = (5.128 * Math.sin(meanDistance)) * RAD;
  const obliquity = 23.439 * RAD;

  const declination = Math.asin(
    Math.sin(eclipticLat) * Math.cos(obliquity) +
      Math.cos(eclipticLat) * Math.sin(obliquity) * Math.sin(eclipticLon)
  );
  const rightAscension = Math.atan2(
    Math.sin(eclipticLon) * Math.cos(obliquity) -
      Math.tan(eclipticLat) * Math.sin(obliquity),
    Math.cos(eclipticLon)
  );

  // 위상 = 태양과 달의 황경 차이
  const sunMeanLongitude = (280.460 + 0.9856474 * d) % 360;
  const phase = normalize360(meanLongitude - sunMeanLongitude) / 360;

  return {
    lat: declination * DEG,
    lng: normalizeLng(rightAscension * DEG - greenwichSiderealDeg(date)),
    phase,
  };
}

/** 위경도 → 단위 방향 벡터. globe.gl과 같은 축 규약을 쓴다. */
export function toDirection({ lat, lng }: SubPoint): [number, number, number] {
  const φ = lat * RAD;
  const λ = lng * RAD;
  return [Math.cos(φ) * Math.sin(λ), Math.sin(φ), Math.cos(φ) * Math.cos(λ)];
}

function normalize360(deg: number): number {
  return ((deg % 360) + 360) % 360;
}

function normalizeLng(deg: number): number {
  const n = normalize360(deg);
  return n > 180 ? n - 360 : n;
}
