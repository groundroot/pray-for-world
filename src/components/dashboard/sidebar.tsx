// dashboard-sidebar — 좌측 아이콘 사이드바 (레퍼런스: Globe Dashboard)
"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { Globe, HeartHandshake, LayoutDashboard, ShieldCheck } from "lucide-react";

const NAV = [
  { href: "/world", icon: Globe, labelKo: "세계", labelEn: "World" },
  { href: "/pray/kr", icon: HeartHandshake, labelKo: "기도", labelEn: "Pray" },
  { href: "/dashboard", icon: LayoutDashboard, labelKo: "내 기도", labelEn: "Dashboard" },
  { href: "/admin/content", icon: ShieldCheck, labelKo: "관리자", labelEn: "Admin" },
];

export function DashboardSidebar({
  locale,
  canManageContent = false,
}: {
  locale: string;
  canManageContent?: boolean;
}) {
  const pathname = usePathname();
  const navigation = canManageContent
    ? NAV
    : NAV.filter(({ href }) => href !== "/admin/content");

  return (
    <aside className="hidden w-14 shrink-0 flex-col items-center gap-2 border-r border-white/10 bg-black/20 py-4 backdrop-blur-md md:flex">
      {navigation.map(({ href, icon: Icon, labelKo, labelEn }) => {
        const active = href !== "/world" && pathname.includes(href.split("/")[1]);
        const label = locale === "ko" ? labelKo : labelEn;
        return (
          <Link
            key={href}
            href={`/${locale}${href}`}
            title={label}
            aria-label={label}
            className={`flex h-10 w-10 items-center justify-center rounded-xl transition-colors ${
              active
                ? "bg-[#4db8ff]/20 text-[#4db8ff]"
                : "text-white/50 hover:bg-white/10 hover:text-white"
            }`}
          >
            <Icon className="h-5 w-5" />
          </Link>
        );
      })}
    </aside>
  );
}
