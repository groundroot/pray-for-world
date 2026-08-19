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
import {
  getCountryDetails,
  getCountryGeo,
} from "@/lib/data-access/country-details/repository";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { LOCALES, type Locale } from "@/lib/i18n/config";
import { Button } from "@/components/ui/button";
import {
  ReligionSection,
  MissionSection,
  PersecutionSection,
} from "@/features/world/country-indicators";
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

  const [topics, topicHistory, religions, mission, persecution, details, geo] = await Promise.all([
    getPrayerTopicsByCountry(supabase, code.toUpperCase(), locale as Locale),
    getPrayerTopicHistory(supabase, code.toUpperCase(), locale as Locale),
    getCountryReligions(supabase, country.id),
    getMissionIndicator(supabase, country.id),
    getPersecutionIndicator(supabase, country.id),
    getCountryDetails(supabase, country.id, locale as Locale),
    getCountryGeo(supabase, country.id),
  ]);

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 py-6 pb-24">
      {/* 국가 헤더 */}
      <header className="mb-6">
        <div className="flex items-center gap-4">
          <span className="text-5xl">{country.emoji_flag}</span>
          <div>
            <h1 className="text-3xl font-semibold">{country.name}</h1>
            <p className="text-muted-foreground">
              {country.capital && (
                <>
                  {dict.world.capital}: {country.capital}
                </>
              )}
              {country.population &&
                ` · ${dict.world.population}: ${country.population.toLocaleString()}`}
            </p>
          </div>
        </div>
        <Link href={`/${locale}/pray/${code}`} className="mt-6 block">
          <Button size="lg" className="w-full">
            {dict.country.prayNow}
          </Button>
        </Link>
      </header>

      {/* 지도 */}
      {geo && (
        <section className="mb-8">
          <h2 className="mb-3 text-xl font-semibold">{dict.country.map}</h2>
          <div className="panel overflow-hidden p-2">
            <CountryMap geojson={geo} className="h-auto w-full" />
          </div>
        </section>
      )}

      {/* 기본 팩트 */}
      <section className="mb-8">
        <h2 className="mb-3 text-xl font-semibold">{dict.country.basicFacts}</h2>
        <dl className="panel grid grid-cols-2 gap-x-4 gap-y-3 p-4 text-sm sm:grid-cols-3">
          <FactItem label={dict.world.capital} value={country.capital} />
          <FactItem
            label={dict.world.population}
            value={country.population ? country.population.toLocaleString() : null}
          />
          <FactItem
            label={dict.country.area}
            value={
              country.areaKm2
                ? `${country.areaKm2.toLocaleString(undefined, { maximumFractionDigits: 0 })} km²`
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

      {/* 정치·문화·사회·경제 상세 */}
      {details && (
        <section className="mb-8">
          <h2 className="mb-3 text-xl font-semibold">{dict.country.overview}</h2>
          <div className="flex flex-col gap-4">
            {/* 정치 체제 및 집권 세력 성향 (보수/진보 등) */}
            <div className="panel p-4">
              <div className="flex items-center justify-between gap-2">
                <h3 className="text-sm font-semibold">{dict.country.government}</h3>
                {details.politicalSpectrumLabel && (
                  <span className="rounded-full bg-blue-500/20 px-2.5 py-0.5 text-xs font-medium text-blue-300">
                    {details.politicalSpectrumLabel}
                  </span>
                )}
              </div>
              {details.rulingPartyName && (
                <p className="mt-2 text-xs font-medium text-amber-300">
                  {locale === "ko" ? "집권 세력 / 정당" : "Ruling Party / Leadership"}: {details.rulingPartyName}
                </p>
              )}
              {(details.politicalNote ?? details.governmentType) && (
                <p className="mt-2 text-sm text-muted-foreground">
                  {details.politicalNote ?? details.governmentType}
                </p>
              )}
            </div>

            {/* 종교의 자유 및 영적 상황 요약 */}
            {details.religiousFreedomNote && (
              <div className="panel border-amber-500/20 bg-amber-500/5 p-4">
                <h3 className="text-sm font-semibold text-amber-200">
                  {locale === "ko" ? "종교의 자유 및 영적 상황" : "Religious Freedom & Spiritual Situation"}
                </h3>
                <p className="mt-2 text-sm leading-relaxed text-amber-100/90">
                  {details.religiousFreedomNote}
                </p>
              </div>
            )}

            <DetailNote title={dict.country.culture} body={details.culturalNote} />
            <DetailNote title={dict.country.society} body={details.socialNote} />
            <DetailNote title={dict.country.economy} body={details.economicNote} />
            {details.sourceName && (
              <p className="text-xs text-muted-foreground">
                {dict.country.source}: {details.sourceName}
                {details.referenceYear ? ` · ${details.referenceYear}` : ""}
              </p>
            )}
          </div>
        </section>
      )}

      {/* 종교·선교·박해 지표 */}
      <ReligionSection religions={religions} locale={locale} dict={dict.country} />
      <MissionSection indicator={mission} locale={locale} dict={dict.country} />
      <PersecutionSection
        indicator={persecution}
        locale={locale}
        dict={dict.country}
      />

      {/* 기도제목 */}
      <section className="mt-8">
        <h2 className="mb-4 text-xl font-semibold">{dict.country.prayerTopics}</h2>
        {topics.length === 0 ? (
          // 기도제목이 없는 166개국에서 "정보 없음"은 막다른 길로 읽힌다.
          // 홈 패널과 같은 안내로 통일한다.
          <p className="panel p-4 text-sm leading-relaxed text-white/60">
            {dict.home.silentPrayerHint}
          </p>
        ) : (
          <ul className="flex flex-col gap-3">
            {topics.map((topic, i) => (
              <li key={topic.id} className="panel p-4">
                <span className="text-sm font-medium text-muted-foreground">
                  {String(i + 1).padStart(2, "0")}
                </span>
                <h3 className="mt-1 font-medium">{topic.title}</h3>
                {topic.body && (
                  <p className="mt-1 text-sm text-muted-foreground">
                    {topic.body}
                  </p>
                )}
              </li>
            ))}
          </ul>
        )}
      </section>

      {/* 이전 기도제목 히스토리 */}
      <PrayerTopicHistory
        history={topicHistory}
        dict={{
          prayerTopicHistory: dict.country.prayerTopicHistory,
          validPeriod: dict.country.validPeriod,
          noData: dict.country.noData,
        }}
      />
    </main>
  );
}

function FactItem({ label, value }: { label: string; value: string | null }) {
  if (!value) return null;
  return (
    <div>
      <dt className="panel-label">{label}</dt>
      <dd className="panel-value mt-0.5 font-medium text-white">{value}</dd>
    </div>
  );
}

function DetailNote({ title, body }: { title: string; body: string | null }) {
  if (!body) return null;
  return (
    <div className="panel p-4">
      <h3 className="mb-1 text-sm font-semibold">{title}</h3>
      <p className="text-sm text-muted-foreground">{body}</p>
    </div>
  );
}
