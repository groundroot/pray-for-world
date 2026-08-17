// 로케일 홈 — 풀 대시보드 레이아웃 (중앙 지구본 + 좌우 패널)
// 디자인 레퍼런스: Globe Dashboard (Dribbble) — 3열, 글래스 패널, 네온 액센트
import Link from "next/link";
import { readFile } from "node:fs/promises";
import path from "node:path";
import { createClient } from "@/lib/supabase/server";
import { getCountries } from "@/lib/data-access/countries/repository";
import { getGlobalPrayerStats } from "@/lib/data-access/prayer-events/stats";
import { getPrayerWirePairs, type PrayerWirePair } from "@/lib/data-access/prayer-events/wire";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { Button } from "@/components/ui/button";
import { GlobeIsland } from "@/components/globe/globe-island";
import { PrayerWire } from "@/components/globe/prayer-wire";
import { DashboardSidebar } from "@/components/dashboard/sidebar";
import { DashboardHeader } from "@/components/dashboard/header";
import { StatCard } from "@/components/dashboard/stat-card";
import { ModeDonut } from "@/components/dashboard/mode-donut";
import { CountryBar } from "@/components/dashboard/country-bar";
import { TrendChart } from "@/components/dashboard/trend-chart";
import { LiveCard } from "@/components/dashboard/live-card";
import type { Locale } from "@/lib/i18n";

// 지구본 재검증 주기 (국가 데이터 반영) — 1일
export const revalidate = 86400;

export default async function HomePage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const dict = await getDictionary(locale as Locale);
  const supabase = await createClient();

  // 로그인 상태 확인 (헤더용)
  const {
    data: { user },
  } = await supabase.auth.getUser();

  // 정보 있는 국가 (has_details) 조회 — 금색 하이라이트용
  const countries = await getCountries(supabase, { locale: locale as Locale });
  const activeCodes = new Set(
    countries.filter((c) => c.has_details).map((c) => c.code)
  );

  // 전체 국가 폴리곤 (Natural Earth, public/data — fs로 직접 읽어 self-fetch 회피)
  let features: unknown[] = [];
  try {
    const raw = await readFile(
      path.join(process.cwd(), "public", "data", "ne_110m_admin_0_countries.geojson"),
      "utf-8"
    );
    features = (JSON.parse(raw) as { features: unknown[] }).features;
  } catch {
    features = [];
  }

  // 전역 기도 통계 (익명 이벤트 기반 — SECURITY.md §7)
  let stats;
  try {
    stats = await getGlobalPrayerStats(supabase);
  } catch {
    stats = null;
  }

  // 기독교 → 비기독교 기도 wire 쌍 (지구본 연결선)
  let wirePairs: PrayerWirePair[] = [];
  try {
    wirePairs = await getPrayerWirePairs(supabase);
  } catch {
    wirePairs = [];
  }

  const silentCount = stats?.byMode.find((m) => m.mode === "silent")?.count ?? 0;
  const readCount = stats?.byMode.find((m) => m.mode === "read")?.count ?? 0;

  return (
    <main className="relative flex h-[100dvh] flex-col overflow-hidden bg-[#050d17]">
      <div className="flex h-full">
        {/* 좌측 사이드바 */}
        <DashboardSidebar locale={locale} />

        <div className="flex flex-1 flex-col">
          {/* 상단 헤더 */}
          <DashboardHeader
            locale={locale}
            isLoggedIn={!!user}
            dict={{
              brand: dict.brand.name,
              search: dict.home.search,
              login: dict.nav.login,
            }}
          />

          {/* 중앙 영역 — 지구본 + 좌우 패널 */}
          <div className="relative flex flex-1">
            {/* 중앙 지구본 (배경) */}
            <GlobeIsland
              countries={features as never}
              activeCodes={activeCodes}
              locale={locale}
              title=""
              subtitle=""
              hint={dict.home.globeHint}
              wirePairs={wirePairs}
              className="absolute inset-0 h-full w-full"
            />

            {/* 좌측 통계 패널 (데스크톱) */}
            {stats && (
              <aside className="pointer-events-none absolute left-0 top-0 z-10 hidden h-full w-60 flex-col gap-3 overflow-y-auto p-3 lg:flex">
                <StatCard
                  label={dict.home.totalSessions}
                  value={stats.totalSessions.toLocaleString()}
                  delta="↑"
                  sub={dict.home.weekSessions}
                  spark={[2, 4, 3, 5, 6, 5, 8, 7, 9, 11, 10, 12]}
                />
                <StatCard
                  label={dict.home.totalMinutes}
                  value={`${stats.totalMinutes.toLocaleString()}m`}
                  accent="#34d399"
                  spark={[3, 5, 4, 6, 5, 7, 9, 8, 10, 12, 11, 14]}
                />
                <StatCard
                  label={dict.home.countriesPrayed}
                  value={stats.countriesPrayed.toLocaleString()}
                  accent="#a78bfa"
                />
              </aside>
            )}

            {/* 우측 차트 패널 (데스크톱) */}
            {stats && (
              <aside className="pointer-events-none absolute right-0 top-0 z-10 hidden h-full w-72 flex-col gap-3 overflow-y-auto p-3 lg:flex">
                <TrendChart
                  data={[2, 3, 2, 4, 5, 4, 6, 7, 6, 8, 9, 11]}
                  label={dict.home.trend}
                />
                <CountryBar data={stats.byCountry} title={dict.home.byCountry} />
                <ModeDonut
                  silent={silentCount}
                  read={readCount}
                  labels={{ silent: dict.home.silent, read: dict.home.read }}
                />
              </aside>
            )}

            {/* 중앙 히어로 (모바일) */}
            <div className="pointer-events-none relative z-10 flex flex-1 flex-col items-center justify-center px-6 text-center lg:hidden">
              <h1 className="text-5xl font-semibold leading-tight text-white whitespace-pre-line drop-shadow-[0_2px_20px_rgba(0,0,0,0.6)]">
                {dict.home.hero}
              </h1>
              <p className="mt-4 max-w-md text-lg text-white/70 drop-shadow">
                {dict.home.subtitle}
              </p>
              <Link href={`/${locale}/world`} className="pointer-events-auto mt-8">
                <Button
                  size="lg"
                  className="h-14 border border-white/20 bg-white/10 px-10 text-base backdrop-blur-xl transition-all hover:scale-[1.03] hover:bg-white/20"
                >
                  {dict.home.startPraying}
                </Button>
              </Link>
            </div>

            {/* 라이브 오버레이 카드 */}
            {stats && stats.todaySessions > 0 && (
              <LiveCard
                count={stats.todaySessions}
                label={dict.home.liveLabel}
                sub={dict.home.liveSub}
              />
            )}
          </div>

          {/* 하단 실시간 기도 피드 */}
          <PrayerWire
            dict={{
              prayingNow: dict.home.prayingNow,
              wireLatest: dict.home.wireLatest,
              wireEmpty: dict.home.wireEmpty,
              silent: dict.prayer.silent,
              read: dict.prayer.read,
            }}
            className="shrink-0 px-4 pb-4"
          />
        </div>
      </div>
    </main>
  );
}
