// /[locale]/pray/[code] — Prayer Mode (로그인 필수)
import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { getCountryByCode } from "@/lib/data-access/countries/repository";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { requireUser } from "@/lib/auth";
import { PrayerTimer } from "@/features/prayer/prayer-timer";
import type { Locale } from "@/lib/i18n";

export const metadata: Metadata = { title: "Pray" };

export default async function PrayPage({
  params,
}: {
  params: Promise<{ locale: string; code: string }>;
}) {
  const { locale, code } = await params;
  await requireUser(locale as Locale); // 미로그인 시 /login으로
  const dict = await getDictionary(locale as Locale);
  const supabase = await createClient();

  const country = await getCountryByCode(
    supabase,
    code.toUpperCase(),
    locale as Locale
  );
  if (!country) notFound();

  // mode는 쿼리로 받지만 기본 silent
  return (
    <main className="flex flex-1 flex-col">
      <PrayerTimer
        locale={locale}
        countryCode={code.toUpperCase()}
        countryName={country.name}
        countryId={country.id}
        mode="silent"
        dict={dict.prayer}
      />
    </main>
  );
}
