// 메인 레이아웃 — 상단 헤더 + 하단 모바일 네비게이션
import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { signOut } from "@/features/auth/actions";
import { Button } from "@/components/ui/button";
import { Home, Globe, User } from "lucide-react";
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
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  return (
    <div className="flex min-h-dvh flex-col">
      <header className="flex items-center justify-between px-4 py-3">
        <Link href={`/${locale}`} className="font-semibold tracking-tight">
          {dict.brand.name}
        </Link>
        {user ? (
          <form action={signOut.bind(null, locale as Locale)}>
            <Button variant="ghost" size="sm">
              {dict.nav.logout}
            </Button>
          </form>
        ) : (
          <Link href={`/${locale}/login`}>
            <Button variant="ghost" size="sm">
              {dict.nav.login}
            </Button>
          </Link>
        )}
      </header>

      <div className="flex-1">{children}</div>

      {/* 하단 모바일 네비게이션 (모바일 우선, md 이상은 숨김) */}
      <nav className="fixed inset-x-0 bottom-0 z-10 border-t bg-background/95 backdrop-blur md:hidden">
        <div className="grid grid-cols-3">
          <Link
            href={`/${locale}/world`}
            className="flex flex-col items-center gap-1 py-3 text-xs"
          >
            <Globe className="h-5 w-5" />
            {dict.nav.world}
          </Link>
          <Link
            href={`/${locale}/dashboard`}
            className="flex flex-col items-center gap-1 py-3 text-xs"
          >
            <User className="h-5 w-5" />
            {dict.nav.dashboard}
          </Link>
          <Link
            href={`/${locale}/world`}
            className="flex flex-col items-center gap-1 py-3 text-xs"
          >
            <Home className="h-5 w-5" />
            {dict.nav.pray}
          </Link>
        </div>
      </nav>
    </div>
  );
}
