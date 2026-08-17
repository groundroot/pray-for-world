// 원격 DB 상태 확인 (service role — Vercel에서 가져온 .env.production 사용)
import { readFileSync } from "node:fs";
import { join } from "node:path";

function loadEnv(file: string): Record<string, string> {
  return Object.fromEntries(
    readFileSync(join(process.cwd(), file), "utf-8")
      .split("\n")
      .filter(Boolean)
      .map((l) => {
        const i = l.indexOf("=");
        return [l.slice(0, i), l.slice(i + 1).replace(/^"|"$/g, "")];
      })
  );
}

const env = { ...loadEnv(".env.local"), ...loadEnv(".env.production") };
const url = env.NEXT_PUBLIC_SUPABASE_URL!;
const key = env.SUPABASE_SERVICE_ROLE_KEY!;
if (!key) {
  console.error("SUPABASE_SERVICE_ROLE_KEY not found");
  process.exit(1);
}

async function get(path: string) {
  const res = await fetch(`${url}/rest/v1/${path}`, {
    headers: { apikey: key, Authorization: `Bearer ${key}` },
  });
  return { status: res.status, body: await res.text() };
}

console.log("=== service role 확인 ===");
const sources = await get("sources?select=name");
console.log("sources:", sources.status, sources.body);
const details = await get("country_details?select=country_id&limit=3");
console.log("details:", details.status, details.body.slice(0, 200));
const geo = await get("country_geo?select=country_id&limit=3");
console.log("geo:", geo.status, geo.body.slice(0, 200));
