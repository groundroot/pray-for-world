// [locale] 레이아웃 — 로케일별 html lang + 전역 스타일
import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { LOCALES, type Locale } from "@/lib/i18n/config";
import { ServiceWorkerRegistration } from "@/components/service-worker-registration";
import "../globals.css";

export const metadata: Metadata = {
  title: {
    default: "Pray for World",
    template: "%s | Pray for World",
  },
  description:
    "Every Nation. Every Language. Every Day. Pray for World.",
  manifest: "/manifest.webmanifest",
  icons: {
    icon: [
      { url: "/icons/icon-192.png", sizes: "192x192", type: "image/png" },
      { url: "/icons/icon-512.png", sizes: "512x512", type: "image/png" },
    ],
  },
};

export function generateStaticParams() {
  return LOCALES.map((locale) => ({ locale }));
}

export default async function LocaleLayout({
  children,
  params,
}: {
  children: React.ReactNode;
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  if (!(LOCALES as readonly string[]).includes(locale)) notFound();

  // 다크 기본 — 지구본·글래스 패널·기도 화면이 모두 어두운 배경을 전제로 설계됐다.
  // 라이트 모드였을 때 로그인 화면만 크림색으로 떠서 다른 제품처럼 보였다.
  return (
    <html lang={locale as Locale} className="dark h-full">
      <body className="min-h-full flex flex-col bg-background text-foreground">
        {children}
        <ServiceWorkerRegistration />
      </body>
    </html>
  );
}
