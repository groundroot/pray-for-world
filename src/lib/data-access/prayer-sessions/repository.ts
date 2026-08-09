// prayer-sessions repository — 기도 세션 저장 (본인 전용)
import type { SupabaseClient } from "@supabase/supabase-js";
import type { PrayerMode } from "@/types/database";

export interface CreateSessionInput {
  userId: string; // 서버가 인증 세션에서 설정 (클라이언트 입력 아님)
  countryId: string;
  mode: PrayerMode;
  startedAt: string; // ISO
  endedAt: string; // ISO
  durationSeconds: number;
  clientId: string; // 클라이언트 생성 UUID (멱등성)
}

/**
 * 기도 세션 저장. user_id는 서버가 설정.
 * client_id 멱등성: 같은 (user_id, client_id) 재시도 시 중복 INSERT 방지.
 */
export async function createPrayerSession(
  supabase: SupabaseClient,
  input: CreateSessionInput
): Promise<{ id: string }> {
  const { data, error } = await supabase
    .from("prayer_sessions")
    .upsert(
      {
        user_id: input.userId,
        country_id: input.countryId,
        mode: input.mode,
        started_at: input.startedAt,
        ended_at: input.endedAt,
        duration_seconds: input.durationSeconds,
        client_id: input.clientId,
      },
      { onConflict: "user_id,client_id", ignoreDuplicates: false }
    )
    .select("id")
    .single();

  if (error) throw error;
  return { id: data.id };
}
