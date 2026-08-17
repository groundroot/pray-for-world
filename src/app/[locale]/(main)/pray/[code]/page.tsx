// /[locale]/pray/[code] — Prayer Mode (로그인 필수)
import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { getCountryByCode } from "@/lib/data-access/countries/repository";
import { getPrayerTopicsByCountry } from "@/lib/data-access/prayer-topics/repository";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { requireUser } from "@/lib/auth";
import { PrayerTimer } from "@/features/prayer/prayer-timer";
import { isPrayerMode } from "@/types/database";
import type { Locale } from "@/lib/i18n";

export const metadata: Metadata = { title: "Pray" };

export default async function PrayPage({
  params,
  searchParams,
}: {
  params: Promise<{ locale: string; code: string }>;
  searchParams: Promise<{ mode?: string }>;
}) {
  const { locale, code } = await params;
  const { mode } = await searchParams;
  await requireUser(locale as Locale); // 미로그인 시 /login으로
  const dict = await getDictionary(locale as Locale);
  const supabase = await createClient();

  const country = await getCountryByCode(
    supabase,
    code.toUpperCase(),
    locale as Locale
  );
  if (!country) notFound();

  // 기도제목 (Read 모드용)
  const topics = await getPrayerTopicsByCountry(
    supabase,
    code.toUpperCase(),
    locale as Locale
  );

  return (
    <main className="flex flex-1 flex-col">
      <PrayerTimer
        locale={locale}
        countryCode={code.toUpperCase()}
        countryName={country.name}
        countryId={country.id}
        mode={isPrayerMode(mode) ? mode : "silent"}
        topics={topics}
        dict={dict.prayer}
      />
    </main>
  );
}
