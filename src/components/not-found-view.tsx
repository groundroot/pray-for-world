"use client";

import Link from "next/link";
import { useSyncExternalStore } from "react";
import { Horizon } from "@/components/horizon";
import type { Locale } from "@/lib/i18n/config";

type Copy = { notFound: string; notFoundHint: string; toWorld: string };

const subscribe = () => () => {};
const localeFromUrl = (): Locale => (location.pathname.startsWith("/en") ? "en" : "ko");

export function NotFoundView({ copy }: { copy: Record<Locale, Copy> }) {
  // 404 HTML은 모든 주소가 한 벌을 같이 쓰므로 한국어로 만들고, 영어 주소면 브라우저에서 바꾼다
  const locale = useSyncExternalStore<Locale>(subscribe, localeFromUrl, () => "ko");
  const text = copy[locale];
  return (
    <main lang={locale} className="flex min-h-[80dvh] flex-1 flex-col items-center px-4 pt-[18dvh] text-center">
      <Horizon className="fixed h-[46dvh]" />
      <h1 className="relative font-heading text-4xl font-bold leading-snug md:text-5xl">{text.notFound}</h1>
      <p className="relative mt-4 text-white/80">{text.notFoundHint}</p>
      <Link
        href={`/${locale}/world`}
        className="relative mt-8 inline-flex h-14 items-center rounded-full bg-accent px-8 font-semibold text-accent-foreground transition-colors hover:bg-[#F2C875]"
      >
        {text.toWorld}
      </Link>
    </main>
  );
}
