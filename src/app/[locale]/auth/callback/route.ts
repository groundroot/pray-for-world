// /[locale]/auth/callback — OAuth / Magic Link 콜백
// 코드 교환 후 세션 쿠키 설정 → 원래 페이지로 리다이렉트
import { NextResponse } from "next/server";
import type { NextRequest } from "next/server";
import { createServerClient } from "@supabase/ssr";
import { LOCALES } from "@/lib/i18n/config";

export async function GET(request: NextRequest) {
  const { searchParams, origin } = new URL(request.url);
  const code = searchParams.get("code");
  // 로그인을 시작한 언어로 돌려보낸다
  const locale = LOCALES.find((l) => request.nextUrl.pathname.startsWith(`/${l}`)) ?? "ko";
  const home = `/${locale}/world`;
  const requestedNext = searchParams.get("next") ?? home;
  const next = requestedNext.startsWith("/") && !requestedNext.startsWith("//")
    ? requestedNext
    : home;

  if (code) {
    const response = NextResponse.redirect(`${origin}${next}`);
    const supabase = createServerClient(
      process.env.NEXT_PUBLIC_SUPABASE_URL!,
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
      {
        cookies: {
          getAll() {
            return request.cookies.getAll();
          },
          setAll(cookiesToSet) {
            cookiesToSet.forEach(({ name, value, options }) => {
              response.cookies.set(name, value, {
                ...options,
                httpOnly: true,
                secure: process.env.NODE_ENV === "production",
              });
            });
          },
        },
      }
    );
    const { error } = await supabase.auth.exchangeCodeForSession(code);
    if (!error) {
      return response;
    }
  }

  // 실패 시 로케일 홈으로
  return NextResponse.redirect(`${origin}/${locale}`);
}
