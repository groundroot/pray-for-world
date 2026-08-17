// /[locale]/world — Country List (Server Component, SSG + ISR)
import type { Metadata } from "next";
import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { getCountries } from "@/lib/data-access/countries/repository";
import { getDictionary } from "@/lib/i18n/dictionaries";
import type { Locale } from "@/lib/i18n";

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
  const countries = await getCountries(supabase, { locale: locale as Locale });

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 py-6">
      <header className="mb-6">
        <h1 className="text-2xl font-semibold">{dict.world.title}</h1>
        <p className="text-muted-foreground">{dict.world.subtitle}</p>
      </header>

      <ul className="grid grid-cols-1 gap-2 sm:grid-cols-2">
        {countries.map((country) => (
          <li key={country.code}>
            <Link
              href={`/${locale}/world/${country.code.toLowerCase()}`}
              className="flex items-center gap-3 rounded-lg border bg-card p-3 transition-colors hover:border-ring"
            >
              <span className="text-2xl">{country.emoji_flag}</span>
              <span className="font-medium">{country.name}</span>
            </Link>
          </li>
        ))}
      </ul>
    </main>
  );
}
