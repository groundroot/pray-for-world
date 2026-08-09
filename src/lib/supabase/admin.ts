// Supabase Admin 클라이언트 (service role — RLS 우회)
// ⚠️ 관리자 검증(SECURITY.md §5)을 통과한 경로에서만 사용. 클라이언트 노출 금지.
import { createClient as createSupabaseClient } from "@supabase/supabase-js";

let cached: ReturnType<typeof createSupabaseClient> | null = null;

export function createAdminClient() {
  if (cached) return cached;
  cached = createSupabaseClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.SUPABASE_SERVICE_ROLE_KEY!,
    { auth: { persistSession: false, autoRefreshToken: false } }
  );
  return cached;
}
