// /[locale]/world/[code] — Country Detail (SSG + ISR)
import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { getCountryByCode } from "@/lib/data-access/countries/repository";
import {
  getPrayerTopicsByCountry,
  getPrayerTopicHistory,
} from "@/lib/data-access/prayer-topics/repository";
import {
  getCountryReligions,
  getMissionIndicator,
  getPersecutionIndicator,
} from "@/lib/data-access/indicators/repository";
import { getCountryDetails } from "@/lib/data-access/country-details/repository";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { LOCALES, type Locale } from "@/lib/i18n/config";
import { Flag } from "@/components/flag";
import {
  ReligionSection,
  MissionSection,
  PersecutionSection,
} from "@/features/world/country-indicators";
import { governmentLabel } from "@/features/world/government-labels";
import { CountryMap } from "@/features/world/country-map";
import { PrayerTopicHistory } from "@/features/world/prayer-topic-history";

export const dynamic = "force-static";
// 콘텐츠 게시/수집 반영 주기 (분기 갱신) — 하루 단위 재검증
export const revalidate = 86400;

/** 국가 코드 전체 목록을 SSG로 프리렌더링 */
export async function generateStaticParams() {
  // build time에는 쿠키 없음 → build 조회용 클라이언트 사용 (RLS-safe)
  const { createBuildClient } = await import("@/lib/supabase/admin");
  const client = createBuildClient();
  const { data } = await client
    .from("countries")
    .select("code")
    .eq("status", "published");
  const codes = (data ?? []) as unknown as Array<{ code: string }>;
  return LOCALES.flatMap((locale) =>
    codes.map((c) => ({ locale, code: c.code.toLowerCase() }))
  );
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ locale: string; code: string }>;
}): Promise<Metadata> {
  const { locale, code } = await params;
  const supabase = await createClient();
  const country = await getCountryByCode(supabase, code.toUpperCase(), locale as Locale);
  return { title: country?.name ?? code };
}

export default async function CountryDetailPage({
  params,
}: {
  params: Promise<{ locale: string; code: string }>;
}) {
  const { locale, code } = await params;
  const dict = await getDictionary(locale as Locale);
  const supabase = await createClient();
  const country = await getCountryByCode(
    supabase,
    code.toUpperCase(),
    locale as Locale
  );

  if (!country) notFound();

  const [topics, topicHistory, religions, mission, persecution, details] = await Promise.all([
    getPrayerTopicsByCountry(supabase, code.toUpperCase(), locale as Locale),
    getPrayerTopicHistory(supabase, code.toUpperCase(), locale as Locale),
    getCountryReligions(supabase, country.id),
    getMissionIndicator(supabase, country.id),
    getPersecutionIndicator(supabase, country.id),
    getCountryDetails(supabase, country.id, locale as Locale),
  ]);

  const governmentType = details?.governmentType
    ? governmentLabel(details.governmentType, locale)
    : null;

  return (
    <main className="w-full flex-1 overflow-x-clip pb-20">
      {/* 국가 헤더 — 밤의 위성 지도가 화면을 채우고 이름이 그 위에 놓인다 */}
      <header className="relative mx-auto w-full max-w-[1200px] px-4 md:px-8 lg:flex lg:min-h-[600px] lg:items-center">
        <CountryMap
          code={country.code}
          label={`${country.name} ${dict.country.map}`}
          capital={country.capital}
          className="relative -mx-[22%] lg:absolute lg:-right-32 lg:top-1/2 lg:mx-0 lg:w-[980px] lg:-translate-y-1/2"
        />
        <div className="relative -mt-6 lg:mt-0 lg:max-w-[440px]">
          <Flag code={country.code} className="h-8 w-12 rounded-[3px]" />
          <h1 className="mt-5 font-heading text-5xl font-bold leading-[1.1] md:text-6xl">
            {country.name}
          </h1>
          <dl className="mt-6 flex flex-wrap gap-x-8 gap-y-3">
            <HeadFact label={dict.world.capital} value={country.capital} />
            <HeadFact
              label={dict.world.population}
              value={country.population?.toLocaleString(locale) ?? null}
            />
          </dl>
          <Link
            href={`/${locale}/pray/${code}`}
            className="mt-8 inline-flex h-13 w-full items-center justify-center rounded-full bg-accent px-9 text-base font-semibold text-accent-foreground transition-colors hover:bg-[#F2C875] sm:w-auto"
          >
            {dict.country.prayNow}
          </Link>
        </div>
      </header>

      <div className="mx-auto mt-14 grid w-full max-w-[1200px] gap-x-20 gap-y-16 px-4 md:px-8 lg:mt-8 lg:grid-cols-[minmax(0,1fr)_340px]">
        <div className="flex min-w-0 flex-col gap-16">
          {/* 기도제목 — 이 페이지에 온 이유이므로 가장 먼저 둔다 */}
          <section>
            <h2 className="font-heading text-3xl font-bold">{dict.country.prayerTopics}</h2>
            {topics.length === 0 ? (
              // 기도제목이 없는 나라에서 "정보 없음"은 막다른 길로 읽힌다.
              // 홈 패널과 같은 안내로 통일한다.
              <p className="mt-5 max-w-[60ch] text-lg leading-relaxed text-white/75">
                {dict.home.silentPrayerHint}
              </p>
            ) : (
              <ul className="mt-6 border-t border-white/10">
                {topics.map((topic) => (
                  <li key={topic.id} className="border-b border-white/10 py-6">
                    <h3 className="flex flex-wrap items-center gap-3 font-heading text-xl font-bold leading-snug">
                      {topic.title}
                      {topic.is_urgent && (
                        <span className="rounded-full bg-[#D2453F]/25 px-2.5 py-0.5 font-sans text-xs font-medium text-[#FFB4A8]">
                          {dict.country.urgent}
                        </span>
                      )}
                    </h3>
                    {topic.body && (
                      <p className="mt-2 max-w-[65ch] leading-relaxed text-white/75">{topic.body}</p>
                    )}
                  </li>
                ))}
              </ul>
            )}

            {/* 이전 기도제목 히스토리 */}
            <PrayerTopicHistory
              history={topicHistory}
              dict={{
                prayerTopicHistory: dict.country.prayerTopicHistory,
                validPeriod: dict.country.validPeriod,
                noData: dict.country.noData,
              }}
            />
          </section>

          {/* 정치·종교·문화·사회·경제 */}
          {details && (
            <section>
              <h2 className="font-heading text-3xl font-bold">{dict.country.overview}</h2>
              <div className="mt-6 flex flex-col gap-8">
                <div>
                  <h3 className="flex flex-wrap items-center gap-3 text-base font-semibold">
                    {dict.country.government}
                    {details.politicalSpectrumLabel && (
                      <span className="rounded-full bg-ice/15 px-2.5 py-0.5 text-xs font-medium text-ice">
                        {details.politicalSpectrumLabel}
                      </span>
                    )}
                  </h3>
                  {(details.politicalNote ?? governmentType) && (
                    <p className="mt-2 max-w-[65ch] leading-relaxed text-white/75">
                      {details.politicalNote ?? governmentType}
                    </p>
                  )}
                  {details.rulingPartyName && (
                    <p className="mt-1 max-w-[65ch] leading-relaxed text-white/75">
                      {dict.country.rulingParty}: {details.rulingPartyName}
                    </p>
                  )}
                </div>
                <DetailNote title={dict.country.religiousFreedom} body={details.religiousFreedomNote} />
                <DetailNote title={dict.country.culture} body={details.culturalNote} />
                <DetailNote title={dict.country.society} body={details.socialNote} />
                <DetailNote title={dict.country.economy} body={details.economicNote} />
              </div>
              {details.sourceName && (
                <p className="mt-6 text-xs text-white/60">
                  {dict.country.source}: {details.sourceName}
                  {details.referenceYear ? ` · ${details.referenceYear}` : ""}
                </p>
              )}
            </section>
          )}
        </div>

        <aside className="flex flex-col gap-12">
          {/* 종교·선교·박해 지표 */}
          <ReligionSection religions={religions} locale={locale} dict={dict.country} />
          <MissionSection indicator={mission} locale={locale} dict={dict.country} />
          <PersecutionSection indicator={persecution} locale={locale} dict={dict.country} />

          <section>
            <h2 className="font-heading text-xl font-bold">{dict.country.basicFacts}</h2>
            <dl className="mt-2 text-sm">
              <FactItem
                label={dict.country.area}
                value={
                  country.areaKm2
                    ? `${country.areaKm2.toLocaleString(locale, { maximumFractionDigits: country.areaKm2 < 10 ? 2 : 0 })} km²`
                    : null
                }
              />
              <FactItem label={dict.country.timezone} value={country.timezone} />
              <FactItem label={dict.country.currency} value={country.currencyCode} />
              <FactItem label={dict.country.callingCode} value={country.callingCode} />
              <FactItem label={dict.country.internetTld} value={country.internetTld} />
              <FactItem
                label={dict.country.driveSide}
                value={
                  country.driveSide
                    ? country.driveSide === "left"
                      ? dict.country.driveLeft
                      : dict.country.driveRight
                    : null
                }
              />
            </dl>
          </section>
        </aside>
      </div>

      <p className="mx-auto mt-16 w-full max-w-[1200px] px-4 text-xs text-white/60 md:px-8">
        {dict.home.imageCredit}
      </p>
    </main>
  );
}

function HeadFact({ label, value }: { label: string; value: string | null }) {
  if (!value) return null;
  return (
    <div>
      <dt className="text-sm text-white/65">{label}</dt>
      <dd className="mt-0.5 text-lg font-medium tabular-nums text-white">{value}</dd>
    </div>
  );
}

function FactItem({ label, value }: { label: string; value: string | null }) {
  if (!value) return null;
  return (
    <div className="flex items-baseline justify-between gap-4 border-b border-white/[0.07] py-2.5 last:border-0">
      <dt className="text-white/65">{label}</dt>
      <dd className="text-right font-medium tabular-nums text-white">{value}</dd>
    </div>
  );
}

function DetailNote({ title, body }: { title: string; body: string | null }) {
  if (!body) return null;
  return (
    <div>
      <h3 className="text-base font-semibold">{title}</h3>
      <p className="mt-2 max-w-[65ch] leading-relaxed text-white/75">{body}</p>
    </div>
  );
}
