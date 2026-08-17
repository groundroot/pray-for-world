// Supabase Admin 클라이언트 (service role — RLS 우회)
// ⚠️ 관리자 검증(SECURITY.md §5)을 통과한 경로에서만 사용. 클라이언트 노출 금지.
import { createClient as createSupabaseClient, type SupabaseClient } from "@supabase/supabase-js";

let cached: SupabaseClient | null = null;
let cachedBuild: SupabaseClient | null = null;

/**
 * service role 클라이언트 — **쓰기 작업 전용**.
 * service role 키가 없으면 즉시 오류 (관리자 액션이 anon으로 조용히 실패하는 것 방지).
 * 제네릭 없이 SupabaseClient로 캐스팅되어 호출부에서 `as unknown as` 없이 쓸 수 있게 한다.
 */
export function createAdminClient(): SupabaseClient {
  if (cached) return cached;
  const key = process.env.SUPABASE_SERVICE_ROLE_KEY;
  if (!key) {
    throw new Error("SUPABASE_SERVICE_ROLE_KEY is required for admin writes");
  }
  cached = createSupabaseClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    key,
    { auth: { persistSession: false, autoRefreshToken: false } }
  ) as unknown as SupabaseClient;
  return cached;
}

/**
 * build-time 조회용 클라이언트 (generateStaticParams 등).
 * 빌드 환경에는 service role이 없을 수 있으므로 anon 폴백 (RLS-safe 조회만).
 * 쓰기 작업에 사용 금지.
 */
export function createBuildClient(): SupabaseClient {
  if (cachedBuild) return cachedBuild;
  const key = process.env.SUPABASE_SERVICE_ROLE_KEY ?? process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!;
  cachedBuild = createSupabaseClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    key,
    { auth: { persistSession: false, autoRefreshToken: false } }
  ) as unknown as SupabaseClient;
  return cachedBuild;
}
