// 로그인 폼 — Email Magic Link + Google/Apple OAuth
"use client";

import { useActionState, useEffect } from "react";
import { Button } from "@/components/ui/button";
import { getNativeOAuthUrl, signInWithEmail, signInWithOAuth } from "@/features/auth/actions";
import { nativeApp, useIsNativeApp } from "@/lib/native-app";
import type { Locale } from "@/lib/i18n";

type Dict = {
  withGoogle: string;
  withApple: string;
  withEmail: string;
  emailPlaceholder: string;
  sendMagicLink: string;
  magicLinkSent: string;
  error: string;
  emailLabel: string;
  or: string;
};

export function LoginForm({
  locale,
  dict,
}: {
  locale: Locale;
  dict: Dict;
}) {
  const [state, formAction, pending] = useActionState(
    signInWithEmail.bind(null, locale),
    {}
  );
  const inApp = useIsNativeApp();

  // 앱: 시스템 브라우저에서 로그인을 마치면 prayforworld://auth-callback?code=… 로 돌아온다
  useEffect(() => {
    const app = nativeApp();
    if (!app) return;
    const listener = Promise.resolve(
      app.Plugins.App.addListener("appUrlOpen", ({ url }) => {
        const { protocol, searchParams } = new URL(url);
        const code = searchParams.get("code");
        if (protocol !== "prayforworld:" || !code) return;
        void app.Plugins.Browser.close().catch(() => {});
        window.location.assign(`/${locale}/auth/callback?code=${encodeURIComponent(code)}`);
      })
    );
    return () => void listener.then((l) => l.remove());
  }, [locale]);

  const signIn = async (name: "google" | "apple") => {
    const app = nativeApp();
    if (!app) return signInWithOAuth(locale, name);
    const url = await getNativeOAuthUrl(name);
    if (url) await app.Plugins.Browser.open({ url });
  };

  const provider =
    "h-12 w-full gap-3 rounded-full border-white/25 bg-background/70 text-base font-medium";

  return (
    <div className="flex w-full flex-col gap-3">
      <Button
        type="button"
        variant="outline"
        className={provider}
        onClick={() => signIn("google")}
      >
        <svg viewBox="0 0 24 24" aria-hidden="true" className="size-5">
          <path fill="#4285F4" d="M23.5 12.27c0-.85-.08-1.67-.22-2.45H12v4.64h6.45a5.52 5.52 0 0 1-2.39 3.62v3h3.87c2.26-2.09 3.57-5.16 3.57-8.81Z" />
          <path fill="#34A853" d="M12 24c3.24 0 5.96-1.07 7.94-2.91l-3.87-3c-1.08.72-2.45 1.15-4.07 1.15-3.13 0-5.78-2.11-6.73-4.96H1.28v3.1A12 12 0 0 0 12 24Z" />
          <path fill="#FBBC05" d="M5.27 14.28a7.2 7.2 0 0 1 0-4.56v-3.1H1.28a12 12 0 0 0 0 10.76l3.99-3.1Z" />
          <path fill="#EA4335" d="M12 4.77c1.76 0 3.35.61 4.6 1.8l3.43-3.43A11.98 11.98 0 0 0 1.28 6.62l3.99 3.1C6.22 6.88 8.87 4.77 12 4.77Z" />
        </svg>
        {dict.withGoogle}
      </Button>
      <Button
        type="button"
        variant="outline"
        className={provider}
        onClick={() => signIn("apple")}
      >
        <svg viewBox="0 0 24 24" aria-hidden="true" fill="currentColor" className="size-5">
          <path d="M17.05 12.54c-.03-2.75 2.24-4.07 2.35-4.13-1.28-1.87-3.27-2.13-3.98-2.16-1.69-.17-3.31 1-4.17 1-.86 0-2.18-.98-3.59-.95-1.84.03-3.55 1.07-4.5 2.72-1.92 3.33-.49 8.26 1.38 10.96.91 1.32 2 2.81 3.43 2.75 1.38-.05 1.9-.89 3.56-.89 1.66 0 2.13.89 3.58.86 1.48-.02 2.42-1.34 3.32-2.67 1.05-1.53 1.48-3.02 1.5-3.1-.03-.01-2.88-1.1-2.91-4.39ZM14.32 4.47c.76-.92 1.27-2.2 1.13-3.47-1.09.04-2.42.73-3.2 1.64-.7.81-1.32 2.11-1.15 3.36 1.22.09 2.46-.62 3.22-1.53Z" />
        </svg>
        {dict.withApple}
      </Button>

      {/* 메일 링크는 앱이 아닌 브라우저에서 열려 로그인이 끝나지 않으므로 앱에서는 숨긴다 */}
      {!inApp && (
        <>
          <div className="my-3 flex items-center gap-3 text-sm text-white/70">
            <div className="h-px flex-1 bg-white/15" />
            <span>{dict.or}</span>
            <div className="h-px flex-1 bg-white/15" />
          </div>

          <form action={formAction} className="flex flex-col gap-3">
            <label htmlFor="email" className="text-sm text-white/85">
              {dict.emailLabel}
            </label>
            <input
              id="email"
              type="email"
              name="email"
              autoComplete="email"
              placeholder={dict.emailPlaceholder}
              required
              aria-invalid={state.error ? true : undefined}
              aria-describedby="login-status"
              className="h-12 rounded-full border border-white/25 bg-background/80 px-5 text-base placeholder:text-white/60"
            />
            <Button type="submit" disabled={pending} className="h-12 w-full rounded-full text-base font-semibold">
              {dict.sendMagicLink}
            </Button>
            <p id="login-status" role="status" className="rounded-2xl bg-background/80 px-5 py-2 text-center text-sm empty:hidden">
              {state.error && <span className="text-destructive">{dict.error}</span>}
              {state.success && dict.magicLinkSent}
            </p>
          </form>
        </>
      )}
    </div>
  );
}
