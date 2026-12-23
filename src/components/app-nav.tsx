// app-nav — 데스크톱 상단·모바일 하단 내비게이션 (현재 위치 표시 때문에 클라이언트)
"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { Globe, Home, User } from "lucide-react";
import { cn } from "@/lib/utils";

type Dict = { home: string; world: string; dashboard: string };

function useItems(locale: string, dict: Dict) {
  const pathname = usePathname();
  return [
    { href: `/${locale}`, label: dict.home, icon: Home, active: pathname === `/${locale}` },
    {
      href: `/${locale}/world`,
      label: dict.world,
      icon: Globe,
      // 기도 화면은 국가를 고른 다음 단계라 "세계"에 속한다
      active: pathname.startsWith(`/${locale}/world`) || pathname.startsWith(`/${locale}/pray`),
    },
    {
      href: `/${locale}/dashboard`,
      label: dict.dashboard,
      icon: User,
      active: pathname.startsWith(`/${locale}/dashboard`),
    },
  ];
}

export function TopNav({ locale, dict }: { locale: string; dict: Dict }) {
  // 홈은 왼쪽 로고가 맡는다
  const items = useItems(locale, dict).slice(1);
  return (
    <nav className="hidden items-center gap-1 md:flex">
      {items.map((item) => (
        <Link
          key={item.href}
          href={item.href}
          aria-current={item.active ? "page" : undefined}
          className={cn(
            "rounded-full px-4 py-2 text-sm transition-colors",
            item.active ? "text-white" : "text-white/60 hover:text-white"
          )}
        >
          <span
            className={cn(
              "border-b pb-1",
              item.active ? "border-accent" : "border-transparent"
            )}
          >
            {item.label}
          </span>
        </Link>
      ))}
    </nav>
  );
}

export function BottomNav({ locale, dict }: { locale: string; dict: Dict }) {
  const items = useItems(locale, dict);
  return (
    <nav className="app-chrome fixed inset-x-0 bottom-0 z-10 border-t bg-background/95 pb-[env(safe-area-inset-bottom)] backdrop-blur md:hidden">
      <div className="grid grid-cols-3">
        {items.map((item) => (
          <Link
            key={item.href}
            href={item.href}
            aria-current={item.active ? "page" : undefined}
            className={cn(
              "flex flex-col items-center gap-1 py-3 text-xs transition-colors",
              item.active ? "text-accent" : "text-white/65"
            )}
          >
            <item.icon className="size-5" strokeWidth={1.75} />
            {item.label}
          </Link>
        ))}
      </div>
    </nav>
  );
}
