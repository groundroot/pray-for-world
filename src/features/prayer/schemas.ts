// 기도 세션 입력 검증 스키마 (서버 바운더리)
// SECURITY.md §9 — duration/시각 일치, mode, country 존재 등 서버 검증
import { z } from "zod";

export const DURATION_MAX = 86400; // 24시간
export const DURATION_MIN = 1;

/** 클라이언트에서 오는 세션 저장 요청 스키마 */
export const createSessionSchema = z.object({
  countryId: z.string().uuid(),
  mode: z.enum(["silent", "read"]),
  startedAt: z.string().datetime(),
  endedAt: z.string().datetime(),
  durationSeconds: z.number().int().min(DURATION_MIN).max(DURATION_MAX),
  clientId: z.string().uuid(),
});

export type CreateSessionInput = z.infer<typeof createSessionSchema>;

/**
 * duration과 started_at/ended_at 일치 검증 (허용 오차 3초)
 */
export function validateDurationConsistency(input: CreateSessionInput) {
  const started = new Date(input.startedAt).getTime();
  const ended = new Date(input.endedAt).getTime();

  if (ended < started) {
    return { ok: false as const, error: "ended_at_before_started_at" };
  }
  if (ended - started > DURATION_MAX * 1000) {
    return { ok: false as const, error: "duration_exceeds_max" };
  }

  const diffSeconds = Math.round((ended - started) / 1000);
  if (Math.abs(diffSeconds - input.durationSeconds) > 3) {
    return { ok: false as const, error: "duration_mismatch" };
  }

  return { ok: true as const };
}
