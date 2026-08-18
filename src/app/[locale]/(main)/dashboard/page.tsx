// /[locale]/dashboard — My Prayer Dashboard (로그인 필수)
//
// 홈 대시보드와 같은 시각 언어를 쓴다 — .panel 글래스 표면, StatCard, 마이크로 라벨.
// 개인 화면만 다른 톤이면 같은 제품으로 읽히지 않는다.
import type { Metadata } from "next";
import Link from "next/link";
import { HeartHandshake } from "lucide-react";
import { createClient } from "@/lib/supabase/server";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { requireUser } from "@/lib/auth";
import { StatCard } from "@/components/dashboard/stat-card";
import {
  getDashboardStats,
  getRecentSessions,
} from "@/lib/data-access/dashboard/repository";
import type { Locale } from "@/lib/i18n";

export const metadata: Metadata = { title: "My Prayer" };

function formatDuration(
  seconds: number,
  dict: { hours: string; minutes: string; seconds: string }
) {
  const h = Math.floor(seconds / 3600);
  const m = Math.floor((seconds % 3600) / 60);
  if (h > 0) return `${h}${dict.hours} ${m}${dict.minutes}`;
  return `${m}${dict.minutes} ${seconds % 60}${dict.seconds}`;
}

export default async function DashboardPage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  // requireUser는 세션 조회를 한다 — 두 번 부르면 왕복이 두 번이다
  const user = await requireUser(locale as Locale);
  const dict = await getDictionary(locale as Locale);
  const supabase = await createClient();

  const { data: profile } = await supabase
    .from("profiles")
    .select("timezone")
    .eq("id", user.id)
    .single();
  const timezone = profile?.timezone ?? "UTC";

  const [stats, recent] = await Promise.all([
    getDashboardStats(supabase, user.id, timezone),
    getRecentSessions(supabase, user.id),
  ]);

  const hasData = stats.sessions > 0;

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 py-8 pb-24">
      <h1 className="text-2xl font-semibold tracking-tight">
        {dict.dashboard.title}
      </h1>

      {/* 통계 — 홈과 같은 StatCard */}
      <div className="mt-6 grid grid-cols-2 gap-3 lg:grid-cols-4">
        <StatCard
          label={dict.dashboard.prayerDays}
          value={String(stats.prayerDays)}
          accent="#4db8ff"
        />
        <StatCard
          label={dict.dashboard.countries}
          value={String(stats.countries)}
          accent="#a78bfa"
        />
        <StatCard
          label={dict.dashboard.prayerTime}
          value={formatDuration(stats.totalSeconds, dict.dashboard)}
          accent="#34d399"
        />
        <StatCard
          label={dict.dashboard.sessions}
          value={String(stats.sessions)}
          accent="#E8B65A"
        />
      </div>

      {/* 최근 기도 */}
      <section className="mt-8 flex flex-col gap-3">
        <h2 className="panel-label">{dict.dashboard.recent}</h2>

        {!hasData ? (
          // 빈 상태는 막다른 길이면 안 된다 — 다음 행동을 준다
          <div className="panel flex flex-col items-center gap-4 p-8 text-center">
            <p className="text-sm text-white/60">{dict.dashboard.noSessions}</p>
            <Link
              href={`/${locale}/world`}
              className="inline-flex items-center gap-2 rounded-xl border border-white/15 bg-white/10 px-5 py-2.5 text-sm font-medium text-white transition-colors hover:bg-white/20"
            >
              <HeartHandshake className="h-4 w-4" />
              {dict.home.startPraying}
            </Link>
          </div>
        ) : (
          <ul className="flex flex-col gap-2">
            {recent.map((s) => (
              <li key={s.id} className="panel flex items-center gap-3 p-3.5">
                <span className="text-2xl leading-none">{s.emoji_flag}</span>
                <span className="flex-1 truncate font-medium text-white">
                  {s.country_name}
                </span>
                <span className="panel-value text-sm text-white/55">
                  {Math.round(s.duration_seconds / 60)}m
                </span>
              </li>
            ))}
          </ul>
        )}
      </section>
    </main>
  );
}
