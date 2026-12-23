// 요청이 들어온 국가 (ISO2). 플랫폼이 붙여 준 국가 헤더만 보고 IP는 읽지 않는다.
// SECURITY.md §1.3 — 국가 수준으로만 쓰고 저장하지 않는다.
import { headers } from "next/headers";

const HEADER_KEYS = [
  "x-vercel-ip-country", // Vercel
  "cf-ipcountry",        // Cloudflare
  "x-geo-country",       // 자체 프록시
];

export async function getRequestCountry(): Promise<string | null> {
  const h = await headers();
  for (const key of HEADER_KEYS) {
    const v = h.get(key)?.trim().toUpperCase();
    // "XX"는 Cloudflare가 국가를 모를 때 쓰는 값이다
    if (v && /^[A-Z]{2}$/.test(v) && v !== "XX" && v !== "T1") return v;
  }
  return null;
}
