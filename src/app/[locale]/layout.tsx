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

  return (
    <html lang={locale as Locale} className="h-full">
      <body className="min-h-full flex flex-col bg-background text-foreground">
        {children}
        <ServiceWorkerRegistration />
      </body>
    </html>
  );
}
