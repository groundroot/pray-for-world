// 대륙 구분 — countries.region 값과 같은 순서로 화면에 놓는다
export const REGIONS = ["Asia", "Africa", "Europe", "Americas", "Oceania"] as const;
export type Region = (typeof REGIONS)[number];

export const regionHash = (region: Region) => region.toLowerCase();
