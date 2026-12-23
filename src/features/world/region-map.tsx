// region-map — 홈의 대륙 고르기. 대륙 이름을 가리키면 지도에서 그 나라들이 켜진다.
"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import { useMemo, useState } from "react";
import { REGIONS, regionHash, type Region } from "./regions";
import { WorldMap } from "./world-map";

export function RegionMap({
  locale,
  countries,
  title,
  regions,
}: {
  locale: string;
  countries: { code: string; region: string | null }[];
  title: string;
  regions: Record<Region, string>;
}) {
  const router = useRouter();
  const [active, setActive] = useState<Region | null>(null);
  const [focus, setFocus] = useState<string | null>(null);
  const lit = useMemo(
    () => new Set(countries.filter((c) => c.region === active).map((c) => c.code)),
    [countries, active]
  );

  return (
    <section aria-labelledby="home-regions" className="mx-auto w-full max-w-[1320px] py-24 md:py-32">
      <h2 id="home-regions" className="mx-auto max-w-[1200px] px-4 font-heading text-4xl font-bold leading-snug md:px-8 md:text-5xl">
        {title}
      </h2>
      <div className="-mx-[12%] mt-8 md:mx-0">
        <WorldMap
          label={title}
          lit={lit}
          focus={focus}
          onHover={setFocus}
          onSelect={(code) => router.push(`/${locale}/world/${code.toLowerCase()}`)}
        />
      </div>
      <ul className="mx-auto mt-6 grid max-w-[1200px] grid-cols-2 gap-x-6 px-4 sm:grid-cols-3 md:px-8 lg:grid-cols-5">
        {REGIONS.map((region) => (
          <li key={region}>
            <Link
              href={`/${locale}/world#${regionHash(region)}`}
              onPointerEnter={() => setActive(region)}
              onPointerLeave={() => setActive(null)}
              onFocus={() => setActive(region)}
              onBlur={() => setActive(null)}
              className="flex items-baseline justify-between border-t border-white/15 py-5 transition-colors hover:border-ice"
            >
              <span className="font-heading text-2xl font-bold">{regions[region]}</span>
              <span className="tabular-nums text-white/65">
                {countries.filter((c) => c.region === region).length}
              </span>
            </Link>
          </li>
        ))}
      </ul>
    </section>
  );
}
