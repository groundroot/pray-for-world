// gdacs — 전 세계 진행 중 재난 이벤트
//
// 출처: GDACS (Global Disaster Alert and Coordination System) — EU JRC / UN OCHA 공동 운영.
// API 키 불필요, GeoJSON. 지진·홍수·태풍·산불·가뭄·화산·쓰나미를 한 엔드포인트로 제공한다.
//
// 왜 GDACS인가: 종류별로 출처를 따로 붙이면(USGS 지진 + NHC 태풍 + FIRMS 화재 …)
// 각기 다른 스키마·좌표계·갱신주기를 맞춰야 한다. GDACS는 이미 통합·경보등급까지 매긴다.
// 전쟁·분쟁은 GDACS 범위 밖이다 (무료로 실시간 제공하는 출처가 없다).

const GDACS_URL =
  "https://www.gdacs.org/gdacsapi/api/events/geteventlist/SEARCH?fromDate=&toDate=&alertlevel=&eventlist=";

/** GDACS 이벤트 종류 코드 */
export type DisasterType = "EQ" | "FL" | "TC" | "WF" | "DR" | "VO" | "TS";

export type AlertLevel = "Green" | "Orange" | "Red";

export interface DisasterEvent {
  id: string;
  type: DisasterType;
  /** 이벤트 이름 (없으면 국가명으로 대체) */
  name: string;
  country: string;
  lat: number;
  lng: number;
  alert: AlertLevel;
  /** 발생 시작일 (YYYY-MM-DD) */
  from: string | null;
  url: string | null;
}

const KNOWN_TYPES = new Set<string>(["EQ", "FL", "TC", "WF", "DR", "VO", "TS"]);

interface GdacsFeature {
  geometry?: { coordinates?: [number, number] };
  properties?: {
    eventid?: number | string;
    eventtype?: string;
    eventname?: string;
    name?: string;
    country?: string;
    alertlevel?: string;
    fromdate?: string;
    url?: { report?: string } | string;
  };
}

/**
 * 진행 중 재난 이벤트 조회.
 * 15분 캐시 — GDACS는 그보다 자주 갱신되지 않고, 매 요청마다 외부 호출을 낼 이유가 없다.
 * 실패 시 빈 배열 (재난 레이어가 없다고 페이지 전체가 죽어선 안 된다).
 */
export async function getDisasters(): Promise<DisasterEvent[]> {
  let features: GdacsFeature[];
  try {
    const res = await fetch(GDACS_URL, { next: { revalidate: 900 } });
    if (!res.ok) return [];
    const json = (await res.json()) as { features?: GdacsFeature[] };
    features = json.features ?? [];
  } catch {
    return [];
  }

  return features.flatMap((f): DisasterEvent[] => {
    const p = f.properties;
    const coords = f.geometry?.coordinates;
    if (!p || !coords) return [];

    const type = p.eventtype?.toUpperCase();
    if (!type || !KNOWN_TYPES.has(type)) return [];

    const [lng, lat] = coords;
    if (typeof lat !== "number" || typeof lng !== "number") return [];

    const alert = p.alertlevel;
    return [
      {
        id: `${type}-${p.eventid ?? `${lat},${lng}`}`,
        type: type as DisasterType,
        name: p.eventname || p.name || p.country || type,
        country: p.country ?? "",
        lat,
        lng,
        alert:
          alert === "Red" || alert === "Orange" || alert === "Green"
            ? alert
            : "Green",
        from: p.fromdate?.slice(0, 10) ?? null,
        url: typeof p.url === "string" ? p.url : (p.url?.report ?? null),
      },
    ];
  });
}
