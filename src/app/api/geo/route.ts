// /api/geo — 접속 국가(ISO 3166-1 alpha-2)만 돌려준다.
//
// 지구본 초기 시점을 방문자 국가에 맞추는 용도. 저장하지 않고 응답에만 쓴다.
// SECURITY.md §1.3 — 정확한 위치는 수집하지 않고 국가 수준으로만 일반화한다.
// IP 자체도 읽지 않는다. 플랫폼이 이미 붙여 준 국가 헤더만 본다.
import { NextResponse } from "next/server";
import { headers } from "next/headers";

// 이 응답은 요청마다 달라진다 — 캐시되면 다른 사람의 국가가 나간다.
export const dynamic = "force-dynamic";

const HEADER_KEYS = [
  "x-vercel-ip-country", // Vercel
  "cf-ipcountry",        // Cloudflare
  "x-geo-country",       // 자체 프록시
];

export async function GET() {
  const h = await headers();
  for (const key of HEADER_KEYS) {
    const v = h.get(key)?.trim().toUpperCase();
    // "XX"는 Cloudflare가 국가를 모를 때 쓰는 값이다
    if (v && /^[A-Z]{2}$/.test(v) && v !== "XX" && v !== "T1") {
      return NextResponse.json({ country: v }, { headers: { "cache-control": "no-store" } });
    }
  }
  // 로컬 개발이나 헤더를 붙여 주지 않는 호스팅 — 클라이언트가 로케일로 대체한다
  return NextResponse.json({ country: null }, { headers: { "cache-control": "no-store" } });
}
