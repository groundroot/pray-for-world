// hero-page — 홈. 밤의 지평선에서 시작해 세계 지도를 지나 새벽으로 끝난다.
import Link from "next/link";
import { ArrowRight } from "lucide-react";
import { AuthLink } from "@/components/auth-link";
import { BrandMark } from "@/components/brand-mark";
import { HomeGlobe } from "@/components/home-globe";
import { HeroLight } from "@/components/hero-light";
import { Horizon } from "@/components/horizon";
import { LegalLinks } from "@/components/legal-links";
import { RegionMap } from "@/features/world/region-map";
import type { CountrySummary } from "@/lib/data-access/countries/repository";
import type { Locale } from "@/lib/i18n/config";
import type { getDictionary } from "@/lib/i18n/dictionaries";

type Dict = Awaited<ReturnType<typeof getDictionary>>;

const primary =
  "group inline-flex h-14 items-center gap-3 rounded-full bg-accent px-8 text-base font-semibold text-accent-foreground transition-colors hover:bg-[#F2C875]";

export function HeroPage({
  locale,
  dict,
  countries,
}: {
  locale: Locale;
  dict: Dict;
  countries: CountrySummary[];
}) {
  return (
    <main className="overflow-x-clip">
      <div className="relative flex min-h-[100dvh] flex-col overflow-hidden">
        <HeroLight />

        <header className="relative z-10 mx-auto flex w-full max-w-[1200px] items-center justify-between px-4 pb-5 pt-[calc(1.25rem+env(safe-area-inset-top))] md:px-8">
          <Link href={`/${locale}`} className="flex items-center gap-2.5 rounded-sm font-heading text-base font-bold">
            <BrandMark className="size-7" />
            {dict.brand.name}
          </Link>
          <AuthLink
            locale={locale}
            dict={dict.nav}
            className="rounded-full border border-white/20 bg-background/60 px-5 py-2.5 text-sm text-white/85 transition-colors hover:border-white/50 hover:text-white"
          />
        </header>

        <section className="relative z-10 mx-auto flex w-full max-w-[1200px] flex-1 flex-col items-center px-4 pb-8 pt-[4dvh] text-center md:px-8 lg:grid lg:grid-cols-[minmax(0,5fr)_minmax(0,6fr)] lg:items-center lg:gap-8 lg:pt-0 lg:text-left">
          <div className="flex flex-col items-center lg:items-start">
            <h1 className="rise font-heading text-[clamp(3.5rem,11vw,6rem)] lg:text-[clamp(3.5rem,6.4vw,5.5rem)] font-bold leading-none tracking-[-0.02em]">
              {dict.home.greeting}
              <span className="text-accent">.</span>
            </h1>
            <p className="rise mt-7 text-lg leading-relaxed text-white/85 [animation-delay:90ms] md:text-xl">
              {dict.home.leadToday}
              <br />
              {dict.home.leadConnect}
            </p>
            <div className="rise mt-10 flex flex-col items-center gap-3 [animation-delay:180ms] sm:flex-row">
              <Link href={`/${locale}/world`} className={primary}>
                {dict.home.begin}
                <ArrowRight className="size-5 transition-transform group-hover:translate-x-1" />
              </Link>
              <Link
                href={`/${locale}/world#globe`}
                className="inline-flex h-14 items-center rounded-full border border-white/25 bg-background/60 px-8 text-base text-white/90 transition-colors hover:border-white/60 hover:text-white"
              >
                {dict.home.explore}
              </Link>
            </div>
          </div>
          <HomeGlobe locale={locale} countries={countries} dict={dict.world.globe} />
        </section>
      </div>

      <RegionMap
        locale={locale}
        countries={countries}
        title={dict.world.subtitle}
        regions={dict.world.regions}
      />

      <section className="relative flex min-h-[86dvh] flex-col items-center overflow-hidden px-4 pt-[14dvh] text-center">
        <Horizon dawnClassName="dawn-on-scroll" className="h-[62dvh] min-h-[380px]" />
        <h2 className="relative max-w-[16ch] font-heading text-4xl font-bold leading-snug md:max-w-none md:text-5xl">
          {dict.home.closing}
        </h2>
        <Link href={`/${locale}/world`} className={`relative mt-9 ${primary}`}>
          {dict.home.begin}
          <ArrowRight className="size-5 transition-transform group-hover:translate-x-1" />
        </Link>
        <div className="relative mt-auto pb-6 pt-[40dvh]">
          <LegalLinks locale={locale} dict={dict.legal} className="justify-center" />
          <p className="mt-3 text-xs text-white/70">{dict.home.imageCredit}</p>
        </div>
      </section>
    </main>
  );
}
