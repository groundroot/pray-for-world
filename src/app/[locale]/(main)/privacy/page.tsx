import type { Metadata } from "next";
import { LegalPage } from "@/components/legal-page";
import { LEGAL } from "@/content/legal";
import { getDictionary } from "@/lib/i18n/dictionaries";
import type { Locale } from "@/lib/i18n";

type Props = { params: Promise<{ locale: string }> };

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  return { title: LEGAL[locale as Locale]?.privacy.title };
}

export default async function PrivacyPage({ params }: Props) {
  const locale = (await params).locale as Locale;
  const dict = await getDictionary(locale);
  return <LegalPage kind="privacy" locale={locale} dict={dict.legal} />;
}
