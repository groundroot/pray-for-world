// 서버 인증 유틸 — 페이지/서버액션에서 세션 사용자 확인
import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import type { Locale } from "@/lib/i18n";

/**
 * 로그인된 사용자 반환. 미로그인이면 로그인 페이지로 리다이렉트.
 * `requireUser`와 달리 리다이렉트 없이 null 반환 (선택적 인증용).
 */
export async function getOptionalUser() {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  return user;
}

/** 로그인 필수 페이지용. 미로그인 시 로그인 페이지로 이동. */
export async function requireUser(locale: Locale) {
  const user = await getOptionalUser();
  if (!user) redirect(`/${locale}/login`);
  return user;
}
