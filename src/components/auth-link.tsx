// auth-link — 로그인 여부에 따라 로그인 링크나 로그아웃 버튼을 보여 준다.
// 페이지는 정적으로 만들어지고 서비스 워커에도 저장되므로 서버 HTML은 항상 로그인 전 모습이다.
// 여기서는 표시용 쿠키만 보고 글자를 바꾼다. 실제 권한 확인은 서버가 한다.
"use client";

import Link from "next/link";
import { useSyncExternalStore } from "react";
import { signOut } from "@/features/auth/actions";
import { SESSION_MARKER } from "@/lib/session-marker";
import type { Locale } from "@/lib/i18n/config";

const subscribe = () => () => {};
const hasSession = () => document.cookie.split("; ").includes(`${SESSION_MARKER}=1`);

export function AuthLink({
  locale,
  dict,
  className,
}: {
  locale: Locale;
  dict: { login: string; logout: string };
  className: string;
}) {
  const signedIn = useSyncExternalStore(subscribe, hasSession, () => false);

  if (!signedIn) {
    return (
      <Link href={`/${locale}/login`} className={className}>
        {dict.login}
      </Link>
    );
  }
  return (
    <form action={signOut.bind(null, locale)}>
      <button type="submit" className={className}>
        {dict.logout}
      </button>
    </form>
  );
}
