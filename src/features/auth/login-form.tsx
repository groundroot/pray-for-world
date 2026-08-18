// 로그인 폼 — Email Magic Link + Google/Apple OAuth
"use client";

import { useActionState } from "react";
import { Button } from "@/components/ui/button";
import { signInWithEmail, signInWithOAuth } from "@/features/auth/actions";
import type { Locale } from "@/lib/i18n";

type Dict = {
  withGoogle: string;
  withApple: string;
  withEmail: string;
  emailPlaceholder: string;
  sendMagicLink: string;
  magicLinkSent: string;
  error: string;
};

export function LoginForm({
  locale,
  dict,
}: {
  locale: Locale;
  dict: Dict;
}) {
  const [state, formAction] = useActionState(
    signInWithEmail.bind(null, locale),
    {}
  );

  return (
    <div className="flex w-full max-w-sm flex-col gap-4">
      <Button
        type="button"
        variant="outline"
        className="h-12 w-full"
        onClick={() => signInWithOAuth(locale, "google")}
      >
        {dict.withGoogle}
      </Button>
      <Button
        type="button"
        variant="outline"
        className="h-12 w-full"
        onClick={() => signInWithOAuth(locale, "apple")}
      >
        {dict.withApple}
      </Button>

      <div className="my-2 flex items-center gap-3 text-xs text-muted-foreground">
        <div className="h-px flex-1 bg-border" />
        <span>{locale === "ko" ? "또는" : "OR"}</span>
        <div className="h-px flex-1 bg-border" />
      </div>

      <form action={formAction} className="flex flex-col gap-3">
        <input
          type="email"
          name="email"
          placeholder={dict.emailPlaceholder}
          required
          className="h-12 rounded-md border bg-card px-4 text-sm outline-none focus:ring-2 focus:ring-ring"
        />
        {state.error && (
          <p className="text-sm text-destructive">{dict.error}</p>
        )}
        {state.success && (
          <p className="text-sm text-emerald-600">{dict.magicLinkSent}</p>
        )}
        <Button type="submit" className="h-12 w-full">
          {dict.sendMagicLink}
        </Button>
      </form>
    </div>
  );
}
