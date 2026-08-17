// scripts/country-data — 수집 산출물 타입 (표준 스키마 매핑 전 원시 데이터)

export interface RawCountryFact {
  /** ISO 3166-1 alpha-2 (대문자) */
  code: string;
  /** 위키백과/위키데이터 타이틀 (조회 키) */
  wikidataId: string | null;
  areaKm2: number | null;
  timezone: string | null;
  currencyCode: string | null;
  callingCode: string | null;
  driveSide: "left" | "right" | null;
  internetTld: string | null;
  capital: string | null;
  population: number | null;
}

export interface RawCountryDetail {
  code: string;
  governmentType: string | null;
  headOfState: string | null;
  independence: string | null;
  gdpNominalUsd: number | null;
  gdpPerCapitaUsd: number | null;
  currencyName: string | null;
  officialLanguage: string | null;
  literacyRate: number | null;
  lifeExpectancy: number | null;
  hdiRank: number | null;
  humanRightsNote: string | null;
  /** 출처 표시용 */
  referenceYear: number;
}

export interface RawGeoFeature {
  code: string;
  /** GeoJSON Feature (Polygon/MultiPolygon) */
  geojson: Record<string, unknown>;
}

/** 출력 파일 한 줄 (JSONL) */
export type OutputLine = RawCountryFact | RawCountryDetail | RawGeoFeature;
