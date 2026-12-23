// [locale] 레이아웃 — 로케일별 html lang + 전역 스타일
import type { Metadata, Viewport } from "next";
import { Gowun_Batang, Noto_Sans_KR } from "next/font/google";
import { notFound } from "next/navigation";
import { LOCALES, type Locale } from "@/lib/i18n/config";
import { ServiceWorkerRegistration } from "@/components/service-worker-registration";
import "../globals.css";

// 제목은 성경 본문을 떠올리게 하는 바탕체, 본문·데이터는 고딕.
// 한글 글리프는 unicode-range로 나뉘어 필요한 조각만 내려받는다.
const display = Gowun_Batang({
  weight: ["400", "700"],
  subsets: ["latin"],
  variable: "--font-display",
});
const body = Noto_Sans_KR({ subsets: ["latin"], variable: "--font-body" });

export const metadata: Metadata = {
  metadataBase: new URL(process.env.NEXT_PUBLIC_APP_URL ?? "http://localhost:3000"),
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
  openGraph: {
    siteName: "Pray for World",
    type: "website",
    images: [{ url: "/images/og.jpg", width: 1200, height: 630 }],
  },
  twitter: { card: "summary_large_image" },
};

export const viewport: Viewport = {
  themeColor: "#06121E",
  colorScheme: "dark",
  // 앱에서 배경이 상태 표시줄 아래까지 이어진다. 헤더는 safe-area만큼 내려온다
  viewportFit: "cover",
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
    // iOS 앱의 웹뷰가 <html>에 기기 정보 스타일을 끼워 넣어 생기는 불일치 경고를 막는다
    <html
      suppressHydrationWarning
      lang={locale as Locale}
      className={`dark h-full ${display.variable} ${body.variable}`}
    >
      <body className="min-h-full flex flex-col bg-background text-foreground">
        {children}
        <ServiceWorkerRegistration />
      </body>
    </html>
  );
}
