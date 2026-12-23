// world-explorer — 지도·지구본·검색·대륙 구분을 묶은 국가 찾기 화면
"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import { useDeferredValue, useMemo, useState } from "react";
import { Globe, Map as MapIcon, Search, X } from "lucide-react";
import type { CountrySummary } from "@/lib/data-access/countries/repository";
import { Flag } from "@/components/flag";
import { cn } from "@/lib/utils";
import { GlobeExplorer } from "./globe-explorer";
import { REGIONS, regionHash, type Region } from "./regions";
import { useHash } from "./use-hash";
import { WorldMap } from "./world-map";

type Dict = {
  title: string;
  search: string;
  searchPlaceholder: string;
  clearSearch: string;
  noResults: string;
  hasTopics: string;
  region: string;
  all: string;
  regions: Record<Region, string>;
  globe: {
    open: string;
    close: string;
    fallback: string;
    loading: string;
    selectHint: string;
    retry: string;
  };
};

export function WorldExplorer({
  locale,
  countries,
  topicCodes,
  dict,
}: {
  locale: string;
  /** 로케일 이름순으로 정렬된 목록 */
  countries: CountrySummary[];
  /** 기도제목이 게시된 국가 */
  topicCodes: string[];
  dict: Dict;
}) {
  const router = useRouter();
  const hash = useHash();
  const [query, setQuery] = useState("");
  const [focus, setFocus] = useState<string | null>(null);

  const globeOpen = hash === "globe";
  const region = REGIONS.find((r) => regionHash(r) === hash) ?? null;
  const topics = useMemo(() => new Set(topicCodes), [topicCodes]);
  const needle = useDeferredValue(query).trim().toLowerCase();

  const visible = useMemo(
    () =>
      countries.filter(
        (c) =>
          (!region || c.region === region) &&
          (!needle ||
            c.name.toLowerCase().includes(needle) ||
            c.capital?.toLowerCase().includes(needle) ||
            c.capitalEn?.toLowerCase().includes(needle) ||
            c.code.toLowerCase() === needle)
      ),
    [countries, region, needle]
  );

  // 거르는 중이면 결과를, 아니면 기도제목이 있는 나라를 밝힌다
  const lit = useMemo(
    () => (region || needle ? new Set(visible.map((c) => c.code)) : topics),
    [region, needle, visible, topics]
  );
  const focused = focus ? countries.find((c) => c.code === focus) : null;
  const open = (code: string) => router.push(`/${locale}/world/${code.toLowerCase()}`);

  return (
    <>
      <div className="relative overflow-hidden">
        {globeOpen ? (
          <div className="h-[min(74dvh,720px)] min-h-[420px]">
            <GlobeExplorer locale={locale} countries={countries} dict={dict.globe} />
          </div>
        ) : (
          // 좁은 화면에서는 태평양 양 끝을 잘라 대륙을 키운다
          <div className="-mx-[12%] md:mx-0">
            <WorldMap
              label={dict.title}
              lit={lit}
              focus={focus}
              onHover={setFocus}
              onSelect={open}
              className="mx-auto max-w-[1320px]"
            />
          </div>
        )}

        <div className="pointer-events-none absolute inset-x-4 bottom-2 flex items-end justify-between gap-4 md:inset-x-8 md:bottom-6">
          <p className="hidden min-h-8 items-center gap-3 font-heading text-xl font-bold md:flex" aria-hidden="true">
            {focused && !globeOpen && (
              <>
                <Flag code={focused.code} className="h-5 w-[30px]" />
                {focused.name}
              </>
            )}
          </p>
          <a
            href={globeOpen ? "#map" : "#globe"}
            className="pointer-events-auto ml-auto inline-flex h-11 items-center gap-2 rounded-full border border-white/20 bg-background/85 px-5 text-sm font-medium text-white transition-colors hover:border-white/50"
          >
            {globeOpen ? <MapIcon className="size-4" /> : <Globe className="size-4" />}
            {globeOpen ? dict.globe.close : dict.globe.open}
          </a>
        </div>
      </div>

      <div className="mx-auto w-full max-w-[1200px] px-4 md:px-8">
        <div className="sticky top-0 z-[5] -mx-4 flex flex-col gap-3 bg-background/95 px-4 py-4 md:-mx-8 md:flex-row md:items-center md:justify-between md:px-8">
          <nav aria-label={dict.region} className="-mx-4 flex gap-1 overflow-x-auto px-4 [scrollbar-width:none] md:mx-0 md:px-0">
            {[null, ...REGIONS].map((r) => (
              <a
                key={r ?? "all"}
                href={r ? `#${regionHash(r)}` : "#all"}
                aria-current={region === r ? "true" : undefined}
                className={cn(
                  "shrink-0 rounded-full px-4 py-2.5 text-sm transition-colors",
                  region === r
                    ? "bg-white/12 font-medium text-white"
                    : "text-white/65 hover:bg-white/6 hover:text-white"
                )}
              >
                {r ? dict.regions[r] : dict.all}
              </a>
            ))}
          </nav>

          <div className="relative md:w-72">
            <Search className="pointer-events-none absolute left-4 top-1/2 size-4 -translate-y-1/2 text-white/60" />
            <input
              type="text"
              role="searchbox"
              aria-label={dict.search}
              placeholder={dict.searchPlaceholder}
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              className="h-11 w-full rounded-full border border-white/15 bg-card pl-11 pr-11 text-base text-white outline-none transition-colors placeholder:text-white/60 focus:border-accent md:text-sm"
            />
            {query && (
              <button
                type="button"
                aria-label={dict.clearSearch}
                onClick={() => setQuery("")}
                className="absolute right-1 top-1/2 grid size-9 -translate-y-1/2 place-items-center rounded-full text-white/65 hover:text-white"
              >
                <X className="size-4" />
              </button>
            )}
          </div>
        </div>

        <p className="flex items-center gap-2 pb-2 pt-1 text-xs text-white/65">
          <TopicMark />
          {dict.hasTopics}
        </p>

        {visible.length === 0 && (
          <p role="status" className="py-16 text-center text-white/70">
            {dict.noResults.replace("{query}", query.trim())}
          </p>
        )}

        {REGIONS.map((r) => {
          const list = visible.filter((c) => c.region === r);
          if (list.length === 0) return null;
          return (
            <section key={r} aria-labelledby={`region-${r}`} className="pb-6 pt-10">
              <h2 id={`region-${r}`} className="flex items-baseline gap-3 pb-4 font-heading text-2xl font-bold">
                {dict.regions[r]}
                <span className="font-sans text-sm font-normal tabular-nums text-white/60">{list.length}</span>
              </h2>
              <ul className="grid grid-cols-2 gap-x-6 border-t border-white/10 sm:grid-cols-3 lg:grid-cols-4">
                {list.map((country) => (
                  <li key={country.code} className="border-b border-white/[0.07]">
                    <Link
                      href={`/${locale}/world/${country.code.toLowerCase()}`}
                      prefetch={false}
                      onPointerEnter={() => setFocus(country.code)}
                      onPointerLeave={() => setFocus(null)}
                      className="group flex min-h-12 items-center gap-3 py-2.5 text-[0.9375rem] leading-snug text-white/85 transition-colors hover:text-white"
                    >
                      <Flag code={country.code} />
                      <span className="underline-offset-4 group-hover:underline">{country.name}</span>
                      {topics.has(country.code) && <TopicMark label={dict.hasTopics} />}
                    </Link>
                  </li>
                ))}
              </ul>
            </section>
          );
        })}
      </div>
    </>
  );
}

function TopicMark({ label }: { label?: string }) {
  return (
    <span className="size-1.5 shrink-0 rounded-full bg-accent" title={label}>
      {label && <span className="sr-only">{label}</span>}
    </span>
  );
}
