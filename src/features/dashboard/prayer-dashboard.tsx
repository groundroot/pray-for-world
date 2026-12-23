// prayer-dashboard — 내 기도 화면. 내 나라에서 기도한 나라로 wire가 이어진다.
import Link from "next/link";
import { ArrowRight } from "lucide-react";
import { Flag } from "@/components/flag";
import { LegalLinks } from "@/components/legal-links";
import { WorldMap } from "@/features/world/world-map";
import type { RecentSession } from "@/lib/data-access/dashboard/repository";
import type { getDictionary } from "@/lib/i18n/dictionaries";
import type { DashboardStats } from "@/types/database";

type Dict = Awaited<ReturnType<typeof getDictionary>>;

function formatDuration(seconds: number, dict: Dict["dashboard"]) {
  const h = Math.floor(seconds / 3600);
  const m = Math.floor((seconds % 3600) / 60);
  if (h > 0) return `${h}${dict.hours} ${m}${dict.minutes}`;
  if (m > 0) return `${m}${dict.minutes}`;
  return `${seconds}${dict.seconds}`;
}

export function PrayerDashboard({
  locale,
  dict,
  stats,
  recent,
  prayedCodes,
  homeCode,
  timezone,
}: {
  locale: string;
  dict: Dict;
  stats: DashboardStats;
  recent: RecentSession[];
  prayedCodes: ReadonlySet<string>;
  /** 접속한 국가 (ISO2) — 기도 wire의 출발지 */
  homeCode: string;
  timezone: string;
}) {
  const date = new Intl.DateTimeFormat(locale, {
    month: "long",
    day: "numeric",
    timeZone: timezone,
  });
  const figures = [
    [dict.dashboard.countries, String(stats.countries)],
    [dict.dashboard.prayerDays, String(stats.prayerDays)],
    [dict.dashboard.prayerTime, formatDuration(stats.totalSeconds, dict.dashboard)],
    [dict.dashboard.sessions, String(stats.sessions)],
  ];

  return (
    <main className="mx-auto w-full max-w-[1200px] flex-1 overflow-x-clip px-4 pb-20 pt-6 md:px-8 md:pt-10">
      <h1 className="font-heading text-4xl font-bold md:text-5xl">{dict.dashboard.title}</h1>

      <WorldMap
        label={dict.dashboard.prayedMap}
        lit={prayedCodes}
        wireFrom={homeCode}
        className="-mx-[12%] mt-6 md:mx-0"
      />

      {stats.sessions === 0 ? (
        // 빈 상태는 막다른 길이면 안 된다 — 다음 행동을 준다
        <div className="mx-auto mt-8 flex max-w-md flex-col items-center gap-6 text-center">
          <p className="text-lg leading-relaxed text-white/85">{dict.dashboard.noSessions}</p>
          <Link
            href={`/${locale}/world`}
            className="inline-flex h-14 items-center gap-3 rounded-full bg-accent px-8 font-semibold text-accent-foreground transition-colors hover:bg-[#F2C875]"
          >
            {dict.home.startPraying}
            <ArrowRight aria-hidden="true" className="size-5" />
          </Link>
        </div>
      ) : (
        <>
          <dl className="mt-8 grid grid-cols-2 gap-x-8 gap-y-6 md:grid-cols-4">
            {figures.map(([label, value]) => (
              <div key={label} className="flex flex-col-reverse gap-1">
                <dt className="text-sm text-white/70">{label}</dt>
                <dd className="text-3xl font-semibold tabular-nums md:text-4xl">{value}</dd>
              </div>
            ))}
          </dl>

          <section className="mt-16">
            <h2 className="font-heading text-2xl font-bold md:text-3xl">{dict.dashboard.recent}</h2>
            <ul className="mt-4 border-b border-white/10 md:columns-2 md:gap-12">
              {recent.map((session) => (
                <li key={session.id} className="break-inside-avoid border-t border-white/10">
                  <Link
                    href={`/${locale}/world/${session.country_code.toLowerCase()}`}
                    className="flex min-h-14 items-center gap-3 py-3 transition-colors hover:text-ice"
                  >
                    <Flag code={session.country_code} />
                    <span className="min-w-0 flex-1 truncate font-medium">{session.country_name}</span>
                    <time dateTime={session.created_at} className="text-sm text-white/70">
                      {date.format(new Date(session.created_at))}
                    </time>
                    <span className="min-w-16 text-right text-sm tabular-nums text-white/85">
                      {formatDuration(session.duration_seconds, dict.dashboard)}
                    </span>
                  </Link>
                </li>
              ))}
            </ul>
          </section>
        </>
      )}
      <LegalLinks locale={locale} dict={dict.legal} className="mt-16 border-t border-white/10 pt-6" />
    </main>
  );
}
