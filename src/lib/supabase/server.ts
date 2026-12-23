// Supabase 서버 클라이언트 (Server Component / Server Action / Route Handler)
// RLS가 적용된 anon/authenticated 키 사용. service role은 admin.ts로 분리.
import { createServerClient } from "@supabase/ssr";
import { cookies } from "next/headers";

export async function createClient() {
  const cookieStore = await cookies();

  return createServerClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
    {
      cookies: {
        getAll() {
          return cookieStore.getAll();
        },
        setAll(cookiesToSet) {
          try {
            cookiesToSet.forEach(({ name, value, options }) =>
              // secure: HTTPS 배포에서 쿠키를 TLS 전송으로만 제한 (SECURITY.md §5)
              cookieStore.set(name, value, {
                ...options,
                httpOnly: true,
                secure: process.env.NODE_ENV === "production",
              })
            );
          } catch {
            // Server Component에서 쿠키 설정 시 호출됨 (미들웨어/proxy에서 처리)
          }
        },
      },
    }
  );
}
