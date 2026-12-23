// account repository — 본인 계정 삭제 (0021 delete_own_account)
import type { SupabaseClient } from "@supabase/supabase-js";

export async function deleteOwnAccount(supabase: SupabaseClient): Promise<void> {
  const { error } = await supabase.rpc("delete_own_account");
  if (error) throw new Error("Failed to delete account");
}
