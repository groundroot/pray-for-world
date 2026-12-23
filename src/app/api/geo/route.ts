// /api/geo — 접속 국가(ISO 3166-1 alpha-2)만 돌려준다.
//
// 지구본 초기 시점과 기도 wire의 출발지를 방문자 국가에 맞추는 용도. 저장하지 않고 응답에만 쓴다.
import { NextResponse } from "next/server";
import { getRequestCountry } from "@/lib/geo/request-country";

// 이 응답은 요청마다 달라진다 — 캐시되면 다른 사람의 국가가 나간다.
export const dynamic = "force-dynamic";

export async function GET() {
  // null이면 로컬 개발이나 헤더를 붙여 주지 않는 호스팅 — 클라이언트가 로케일로 대체한다
  return NextResponse.json({ country: await getRequestCountry() }, { headers: { "cache-control": "no-store" } });
}
