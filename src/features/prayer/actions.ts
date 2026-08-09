// prayer 서버 액션 — 세션 저장 (user_id는 서버 설정)
"use server";

import { createClient } from "@/lib/supabase/server";
import { createPrayerSession } from "@/lib/data-access/prayer-sessions/repository";
import {
  createSessionSchema,
  validateDurationConsistency,
} from "@/features/prayer/schemas";

export type SaveSessionState =
  | { status: "idle" }
  | { status: "saved"; sessionId: string }
  | { status: "error"; error: string };

/**
 * 기도 세션 저장.
 * - user_id: 인증 세션에서 서버가 설정 (클라이언트 입력 무시)
 * - country_id: published 국가 존재 확인
 * - duration/started_at/ended_at 일치 검증
 * - client_id 멱등성
 */
export async function savePrayerSession(
  _prevState: SaveSessionState,
  formData: FormData
): Promise<SaveSessionState> {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) return { status: "error", error: "unauthorized" };

  const raw = {
    countryId: formData.get("countryId"),
    mode: formData.get("mode"),
    startedAt: formData.get("startedAt"),
    endedAt: formData.get("endedAt"),
    durationSeconds: Number(formData.get("durationSeconds")),
    clientId: formData.get("clientId"),
  };

  const parsed = createSessionSchema.safeParse(raw);
  if (!parsed.success) return { status: "error", error: "invalid_input" };

  const consistency = validateDurationConsistency(parsed.data);
  if (!consistency.ok) return { status: "error", error: consistency.error };

  // published 국가 존재 확인
  const { data: country, error: countryError } = await supabase
    .from("countries")
    .select("id")
    .eq("id", parsed.data.countryId)
    .eq("status", "published")
    .single();
  if (countryError || !country) return { status: "error", error: "invalid_country" };

  try {
    const { id } = await createPrayerSession(supabase, {
      userId: user.id,
      countryId: parsed.data.countryId,
      mode: parsed.data.mode,
      startedAt: parsed.data.startedAt,
      endedAt: parsed.data.endedAt,
      durationSeconds: parsed.data.durationSeconds,
      clientId: parsed.data.clientId,
    });
    return { status: "saved", sessionId: id };
  } catch (e) {
    // 중복 (이미 저장된 client_id)도 성공으로 간주
    if (e && typeof e === "object" && "code" in e && (e as { code: string }).code === "23505") {
      return { status: "saved", sessionId: "" };
    }
    return { status: "error", error: "save_failed" };
  }
}
