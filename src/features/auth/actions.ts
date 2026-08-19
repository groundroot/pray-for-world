// auth server actions — 로그인(Google/Apple OAuth, Email Magic Link), 로그아웃
"use server";

import { redirect } from "next/navigation";
import { headers } from "next/headers";
import { z } from "zod";
import { createClient } from "@/lib/supabase/server";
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
  redirect(`/${locale}`);
}
