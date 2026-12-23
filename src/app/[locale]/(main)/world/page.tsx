// /[locale]/world — Country List (Server Component, SSG + ISR)
import type { Metadata } from "next";
import { createClient } from "@/lib/supabase/server";
import { getCountries } from "@/lib/data-access/countries/repository";
import { getDictionary } from "@/lib/i18n/dictionaries";
import type { Locale } from "@/lib/i18n";
import { getCountryCodesWithTopics } from "@/lib/data-access/prayer-topics/repository";
import { WorldExplorer } from "@/features/world/world-explorer";

export const dynamic = "force-static";
// 국가 정보 반영 주기 (분기 갱신) — 하루 단위 재검증
export const revalidate = 86400;

export async function generateMetadata({
  params,
}: {
  params: Promise<{ locale: string }>;
}): Promise<Metadata> {
  const { locale } = await params;
  const dict = await getDictionary(locale as Locale);
  return { title: dict.world.title };
}

export default async function WorldPage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const dict = await getDictionary(locale as Locale);
  const supabase = await createClient();
  const [countries, topicCodes] = await Promise.all([
    getCountries(supabase, { locale: locale as Locale }),
    getCountryCodesWithTopics(supabase),
  ]);
  const collator = new Intl.Collator(locale);
  countries.sort((a, b) => collator.compare(a.name, b.name));

  return (
    <main className="w-full flex-1 pb-16">
      <header className="mx-auto w-full max-w-[1200px] px-4 pb-4 pt-8 md:px-8 md:pt-12">
        <h1 className="font-heading text-4xl font-bold leading-tight md:text-5xl">
          {dict.world.subtitle}
        </h1>
        <p className="mt-3 text-white/70">
          {dict.world.summary
            .replace("{count}", String(countries.length))
            .replace("{topics}", String(topicCodes.length))}
        </p>
      </header>

      <WorldExplorer
        locale={locale}
        countries={countries}
        topicCodes={topicCodes}
        dict={dict.world}
      />
    </main>
  );
}
