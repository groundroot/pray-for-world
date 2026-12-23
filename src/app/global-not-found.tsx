// 404 — 어떤 경로와도 맞지 않는 주소. 최상위 레이아웃이 [locale] 아래에 있어서
// 일반 not-found는 빈 HTML을 먼저 보내고 하얗게 깜빡인다. 이 파일은 완성된 HTML로 응답한다.
import type { Metadata } from "next";
import { Gowun_Batang, Noto_Sans_KR } from "next/font/google";
import { NotFoundView } from "@/components/not-found-view";
import { getDictionary } from "@/lib/i18n/dictionaries";
import "./globals.css";

const display = Gowun_Batang({ weight: ["400", "700"], subsets: ["latin"], variable: "--font-display" });
const body = Noto_Sans_KR({ subsets: ["latin"], variable: "--font-body" });

export const metadata: Metadata = { title: "404 | Pray for World" };

export default async function GlobalNotFound() {
  const [ko, en] = await Promise.all([getDictionary("ko"), getDictionary("en")]);
  return (
    <html lang="ko" className={`dark h-full ${display.variable} ${body.variable}`}>
      <body className="min-h-full flex flex-col bg-background text-foreground">
        <NotFoundView copy={{ ko: ko.common, en: en.common }} />
      </body>
    </html>
  );
}
