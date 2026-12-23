// 메인 레이아웃 — 상단 헤더 + 하단 모바일 네비게이션
import Link from "next/link";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { buttonVariants } from "@/components/ui/button";
import { AuthLink } from "@/components/auth-link";
import { BrandMark } from "@/components/brand-mark";
import { BottomNav, TopNav } from "@/components/app-nav";
import type { Locale } from "@/lib/i18n";

export default async function MainLayout({
  children,
  params,
}: {
  children: React.ReactNode;
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const dict = await getDictionary(locale as Locale);

  return (
    <div className="flex min-h-dvh flex-col">
      <header className="app-chrome relative z-10 mx-auto flex w-full max-w-[1200px] items-center justify-between gap-6 px-4 pb-4 pt-[calc(1rem+env(safe-area-inset-top))] md:px-8">
        <Link href={`/${locale}`} className="flex items-center gap-2.5 rounded-sm font-heading text-base font-bold">
          <BrandMark className="size-7" />
          {dict.brand.name}
        </Link>
        <div className="mr-auto">
          <TopNav locale={locale} dict={dict.nav} />
        </div>
        <AuthLink
          locale={locale as Locale}
          dict={dict.nav}
          className={buttonVariants({ variant: "ghost", size: "sm" })}
        />
      </header>

      {/* 모바일 하단 내비게이션 높이만큼 비워 마지막 줄이 가리지 않게 한다 */}
      <div className="flex flex-1 flex-col pb-20 md:pb-0">{children}</div>

      <BottomNav locale={locale} dict={dict.nav} />
    </div>
  );
}
