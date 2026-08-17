// dashboard-header — 상단 헤더 (브랜드 + 검색 + 사용자 상태)
// 레퍼런스: Globe Dashboard 상단 바
import Link from "next/link";
import { Search, User } from "lucide-react";

export function DashboardHeader({
  locale,
  dict,
  isLoggedIn,
}: {
  locale: string;
  dict: { brand: string; search: string; login: string };
  isLoggedIn: boolean;
}) {
  return (
    <header className="flex h-14 shrink-0 items-center gap-4 border-b border-white/10 bg-black/20 px-4 backdrop-blur-md">
      {/* 브랜드 */}
      <Link href={`/${locale}`} className="text-sm font-semibold text-white">
        {dict.brand}
      </Link>

      {/* 검색 */}
      <div className="ml-4 hidden flex-1 items-center gap-2 rounded-xl border border-white/10 bg-white/5 px-3 py-2 sm:flex">
        <Search className="h-4 w-4 text-white/40" />
        <span className="text-sm text-white/40">{dict.search}</span>
      </div>

      {/* 사용자 상태 */}
      <div className="ml-auto flex items-center gap-3">
        {isLoggedIn ? (
          <Link
            href={`/${locale}/dashboard`}
            className="flex h-9 w-9 items-center justify-center rounded-full border border-white/15 bg-white/10"
            title="Dashboard"
          >
            <User className="h-4 w-4 text-white" />
          </Link>
        ) : (
          <Link
            href={`/${locale}/login`}
            className="rounded-xl border border-white/15 bg-white/10 px-4 py-2 text-sm text-white transition-colors hover:bg-white/20"
          >
            {dict.login}
          </Link>
        )}
      </div>
    </header>
  );
}
