// /[locale]/dashboard — My Prayer Dashboard (로그인 필수)
import type { Metadata } from "next";
import { createClient } from "@/lib/supabase/server";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { requireUser } from "@/lib/auth";
import {
  getDashboardStats,
  getRecentSessions,
} from "@/lib/data-access/dashboard/repository";
import type { Locale } from "@/lib/i18n";

export const metadata: Metadata = { title: "My Prayer" };

function formatDuration(seconds: number, dict: {
  hours: string;
  minutes: string;
  seconds: string;
}) {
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
  await requireUser(locale as Locale);
  const dict = await getDictionary(locale as Locale);
  const supabase = await createClient();
  const user = await requireUser(locale as Locale);

  // 프로필 timezone 조회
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

  const cards = [
    { label: dict.dashboard.prayerDays, value: stats.prayerDays },
    { label: dict.dashboard.countries, value: stats.countries },
    {
      label: dict.dashboard.prayerTime,
      value: formatDuration(stats.totalSeconds, dict.dashboard),
    },
    { label: dict.dashboard.sessions, value: stats.sessions },
  ];

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 py-6 pb-24">
      <h1 className="text-2xl font-semibold">{dict.dashboard.title}</h1>

      {/* 통계 카드 */}
      <div className="mt-6 grid grid-cols-2 gap-3">
        {cards.map((card) => (
          <div
            key={card.label}
            className="rounded-lg border bg-card p-4 text-center"
          >
            <p className="text-2xl font-semibold">{card.value}</p>
            <p className="mt-1 text-xs text-muted-foreground">{card.label}</p>
          </div>
        ))}
      </div>

      {/* 최근 기도 */}
      <section className="mt-8">
        <h2 className="mb-4 text-lg font-semibold">
          {dict.dashboard.recent}
        </h2>
        {recent.length === 0 ? (
          <p className="text-muted-foreground">{dict.dashboard.noSessions}</p>
        ) : (
          <ul className="flex flex-col gap-2">
            {recent.map((s) => (
              <li
                key={s.id}
                className="flex items-center gap-3 rounded-lg border bg-card p-3"
              >
                <span className="text-xl">{s.emoji_flag}</span>
                <span className="flex-1 font-medium">{s.country_name}</span>
                <span className="text-sm text-muted-foreground">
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
