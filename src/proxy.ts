// proxy.ts — Next.js 16 middleware(proxy) — 로케일 감지 리다이렉트 + 인증 세션 갱신
// 참고: node_modules/next/dist/docs/01-app/02-guides/internationalization.md
import { NextResponse } from "next/server";
import type { NextRequest } from "next/server";
import { createServerClient } from "@supabase/ssr";
import { LOCALES, DEFAULT_LOCALE } from "@/lib/i18n/config";
import { SESSION_MARKER, SESSION_MARKER_OPTIONS } from "@/lib/session-marker";

export async function proxy(request: NextRequest) {
  let response = NextResponse.next({ request });

  // ── 1) Supabase 세션 쿠키 갱신 (인증 상태 유지) ──
  const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
  if (supabaseUrl && supabaseAnonKey) {
    const supabase = createServerClient(supabaseUrl, supabaseAnonKey, {
      cookies: {
        getAll() {
          return request.cookies.getAll();
        },
        setAll(cookiesToSet) {
          cookiesToSet.forEach(({ name, value }) =>
            request.cookies.set(name, value)
          );
          response = NextResponse.next({ request });
          cookiesToSet.forEach(({ name, value, options }) =>
            // secure: HTTPS 배포에서 쿠키를 TLS 전송으로만 제한 (SECURITY.md §5)
            response.cookies.set(name, value, {
              ...options,
              httpOnly: true,
              secure: process.env.NODE_ENV === "production",
            })
          );
        },
      },
    });
    const {
      data: { user },
    } = await supabase.auth.getUser();

    // 정적 페이지의 헤더가 로그인 여부를 알 수 있게 표시만 남긴다
    const marked = request.cookies.has(SESSION_MARKER);
    if (user && !marked) response.cookies.set(SESSION_MARKER, "1", SESSION_MARKER_OPTIONS);
    if (!user && marked) response.cookies.delete(SESSION_MARKER);
  }

  // ── 2) 로케일 감지 리다이렉트 (/ → /ko 또는 /en) ──
  const { pathname } = request.nextUrl;

  // 루트가 아닌 정적 자산/_next 경로는 건너뜀
  // /api는 로케일이 없는 경로다 — 리다이렉트하면 /ko/api/... 로 끌려가 404가 된다.
  if (
    pathname.startsWith("/api/") ||
    pathname.startsWith("/_next") ||
    pathname.startsWith("/favicon") ||
    pathname.startsWith("/manifest") ||
    pathname.startsWith("/icons") ||
    pathname.startsWith("/images")
  ) {
    return response;
  }

  const pathnameHasLocale = LOCALES.some(
    (locale) =>
      pathname.startsWith(`/${locale}/`) || pathname === `/${locale}`
  );
  if (pathnameHasLocale) return response;

  // 브라우저 언어 감지 → 지원 로케일 매칭, 없으면 기본값
  const acceptLanguage = request.headers.get("accept-language") ?? "";
  const detected = acceptLanguage
    .split(",")
    .map((l) => l.split(";")[0].trim().toLowerCase().slice(0, 2))
    .find((l) => (LOCALES as readonly string[]).includes(l));

  const locale = detected ?? DEFAULT_LOCALE;
  const url = request.nextUrl.clone();
  url.pathname = `/${locale}${pathname}`;
  return NextResponse.redirect(url);
}

export const config = {
  matcher: [
    // _next 내부 경로와 "확장자가 있는 마지막 경로 세그먼트"(= public/ 정적 파일)는 제외한다.
    // 파일을 하나씩 열거하면 자산을 추가할 때마다 리다이렉트에 걸린다 —
    // sw.js가 그랬고, /textures/*.jpg가 같은 이유로 307을 맞았다.
    "/((?!_next/|.*\\.[^/]+$).*)",
  ],
};
