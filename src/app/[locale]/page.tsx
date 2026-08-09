// 로케일 홈 — Hero + START PRAYING
import Link from "next/link";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { Button } from "@/components/ui/button";
import type { Locale } from "@/lib/i18n";

export default async function HomePage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const dict = await getDictionary(locale as Locale);

  return (
    <main className="flex flex-1 flex-col items-center justify-center px-6 py-16 text-center">
      <p className="text-sm uppercase tracking-widest text-muted-foreground">
        {dict.brand.tagline}
      </p>
      <h1 className="mt-6 text-5xl font-semibold leading-tight whitespace-pre-line">
        {dict.home.hero}
      </h1>
      <p className="mt-4 max-w-md text-lg text-muted-foreground">
        {dict.home.subtitle}
      </p>
      <Link href={`/${locale}/world`} className="mt-10">
        <Button size="lg" className="h-13 px-8 text-base">
          {dict.home.startPraying}
        </Button>
      </Link>
    </main>
  );
}
