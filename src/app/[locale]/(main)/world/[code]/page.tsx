// /[locale]/world/[code] — Country Detail (SSG)
import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { getCountryByCode } from "@/lib/data-access/countries/repository";
import { getPrayerTopicsByCountry } from "@/lib/data-access/prayer-topics/repository";
import {
  getCountryReligions,
  getMissionIndicator,
  getPersecutionIndicator,
} from "@/lib/data-access/indicators/repository";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { Button } from "@/components/ui/button";
import {
  ReligionSection,
  MissionSection,
  PersecutionSection,
} from "@/features/world/country-indicators";
import type { Locale } from "@/lib/i18n";

export const dynamic = "force-static";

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

  const topics = await getPrayerTopicsByCountry(
    supabase,
    code.toUpperCase(),
    locale as Locale
  );

  const [religions, mission, persecution] = await Promise.all([
    getCountryReligions(supabase, country.id),
    getMissionIndicator(supabase, country.id),
    getPersecutionIndicator(supabase, country.id),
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

      {/* 종교·선교·박해 지표 */}
      <ReligionSection religions={religions} locale={locale} dict={dict.country} />
      <MissionSection indicator={mission} dict={dict.country} />
      <PersecutionSection
        indicator={persecution}
        locale={locale}
        dict={dict.country}
      />

      {/* 기도제목 */}
      <section className="mt-8">
        <h2 className="mb-4 text-xl font-semibold">{dict.country.prayerTopics}</h2>
        {topics.length === 0 ? (
          <p className="text-muted-foreground">{dict.country.noData}</p>
        ) : (
          <ul className="flex flex-col gap-3">
            {topics.map((topic, i) => (
              <li key={topic.id} className="rounded-lg border bg-card p-4">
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
    </main>
  );
}
