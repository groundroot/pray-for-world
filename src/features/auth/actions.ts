// auth server actions — 로그인(Google/Apple OAuth, Email Magic Link), 로그아웃
"use server";

import { redirect } from "next/navigation";
import { cookies, headers } from "next/headers";
import { z } from "zod";
import { createClient } from "@/lib/supabase/server";
import { deleteOwnAccount } from "@/lib/data-access/account/repository";
import { SESSION_MARKER } from "@/lib/session-marker";
import type { Locale } from "@/lib/i18n";

const emailSchema = z.string().email().trim();

export type AuthState = {
  error?: string;
  success?: boolean;
};

/**
 * 이메일 매직 링크 로그인.
 * 로케일을 redirectTo에 포함해 로그인 후 원래 로케일로 돌아온다.
 */
export async function signInWithEmail(
  locale: Locale,
  prevState: AuthState,
  formData: FormData
): Promise<AuthState> {
  const email = formData.get("email");
  const parsed = emailSchema.safeParse(email);
  if (!parsed.success) {
    return { error: "invalid_email" };
  }

  const supabase = await createClient();
  const origin =
    (await headers()).get("origin") ?? process.env.NEXT_PUBLIC_APP_URL;
  if (!origin) return { error: "login_error" };

  const { error } = await supabase.auth.signInWithOtp({
    email: parsed.data,
    options: {
      emailRedirectTo: `${origin}/${locale}/auth/callback`,
    },
  });

  if (error) return { error: "login_error" };
  return { success: true };
}

/**
 * OAuth 로그인 (Google / Apple) — 로그인 페이지로 리다이렉트.
 */
export async function signInWithOAuth(
  locale: Locale,
  provider: "google" | "apple"
): Promise<void> {
  const supabase = await createClient();
  const origin =
    (await headers()).get("origin") ?? process.env.NEXT_PUBLIC_APP_URL;
  if (!origin) throw new Error("OAuth login failed");

  const { data, error } = await supabase.auth.signInWithOAuth({
    provider,
    options: {
      redirectTo: `${origin}/${locale}/auth/callback`,
    },
  });

  if (error) throw new Error("OAuth login failed");
  if (!data.url) throw new Error("OAuth login failed");
  redirect(data.url);
}

/** 로그아웃 — 홈으로 리다이렉트 */
export async function signOut(locale: Locale): Promise<void> {
  const supabase = await createClient();
  await supabase.auth.signOut();
  (await cookies()).delete(SESSION_MARKER);
  redirect(`/${locale}`);
}

/**
 * iOS 앱용 OAuth 주소. Google은 앱 안의 웹뷰 로그인을 막으므로 앱이 이 주소를 시스템 브라우저로 열고,
 * 앱 주소(prayforworld://)로 돌아온 code를 웹뷰의 콜백에 넘긴다. 검증값(PKCE)은 웹뷰 쿠키에 남는다.
 */
export async function getNativeOAuthUrl(
  provider: "google" | "apple"
): Promise<string | null> {
  const supabase = await createClient();
  const { data, error } = await supabase.auth.signInWithOAuth({
    provider,
    options: { redirectTo: "prayforworld://auth-callback", skipBrowserRedirect: true },
  });
  return error ? null : data.url;
}

/** 계정과 기도 기록을 영구 삭제하고 완료 안내로 이동한다. */
export async function deleteAccount(
  locale: Locale,
  _prevState: { error: boolean }
): Promise<{ error: boolean }> {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user) redirect(`/${locale}/account`);

  try {
    await deleteOwnAccount(supabase);
  } catch {
    return { error: true };
  }
  // 계정이 사라졌으므로 서버 로그아웃 대신 이 기기의 세션만 지운다
  await supabase.auth.signOut({ scope: "local" });
  (await cookies()).delete(SESSION_MARKER);
  redirect(`/${locale}/account?deleted=1`);
}
