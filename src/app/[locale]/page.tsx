import { HeroPage } from "@/components/hero-page";
import { getCountries } from "@/lib/data-access/countries/repository";
import { getDictionary } from "@/lib/i18n/dictionaries";
import type { Locale } from "@/lib/i18n";
import { createClient } from "@/lib/supabase/server";

export const dynamic = "force-static";
export const revalidate = 86400;

export default async function HomePage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const dict = await getDictionary(locale as Locale);
  const supabase = await createClient();
  const countries = await getCountries(supabase, { locale: locale as Locale });

  return (
    <HeroPage
      locale={locale as Locale}
      dict={dict}
      countries={countries.map(({ code, region }) => ({ code, region }))}
    />
  );
}
