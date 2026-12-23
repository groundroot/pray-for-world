"use client";

import dynamic from "next/dynamic";
import { useEffect, useMemo, useState } from "react";
import type { CountrySummary } from "@/lib/data-access/countries/repository";
import type { CountryFeature } from "@/components/globe/globe-island";
import { homeCountry } from "@/lib/geo/home-country";
import { wiresFrom } from "@/lib/geo/prayer-wires";
import { useVisitorCountry } from "./use-visitor-country";

type FeatureCollection = {
  type: "FeatureCollection";
  features: CountryFeature[];
};

const GlobeIsland = dynamic(
  () => import("@/components/globe/globe-island").then((module) => module.GlobeIsland),
  { ssr: false }
);

/** 3D 지구본 무대. 열었을 때만 마운트되므로 무거운 자산은 그때 받는다. */
export function GlobeExplorer({
  locale,
  countries,
  dict,
  ambient,
}: {
  locale: string;
  countries: CountrySummary[];
  dict: { fallback: string; loading: string; selectHint: string; retry: string };
  ambient?: boolean;
}) {
  const [geojson, setGeojson] = useState<FeatureCollection | null>(null);
  const [loadError, setLoadError] = useState(false);
  const visitor = useVisitorCountry(homeCountry(locale));
  // 내가 있는 나라에서 세계 각 나라로 이어지는 기도 wire
  const wirePairs = useMemo(() => (visitor ? wiresFrom(visitor) : []), [visitor]);

  useEffect(() => {
    if (geojson || loadError) return;

    const controller = new AbortController();
    fetch("/data/ne_110m_admin_0_countries.geojson", {
      signal: controller.signal,
      headers: { Accept: "application/geo+json, application/json" },
    })
      .then((response) => {
        if (!response.ok) throw new Error("GeoJSON request failed");
        return response.json() as Promise<FeatureCollection>;
      })
      .then((data) => {
        if (data.type !== "FeatureCollection" || !Array.isArray(data.features)) {
          throw new Error("Invalid GeoJSON");
        }
        setGeojson(data);
      })
      .catch((error: unknown) => {
        if (error instanceof DOMException && error.name === "AbortError") return;
        setLoadError(true);
      });

    return () => controller.abort();
  }, [geojson, loadError]);

  const activeCodes = useMemo(
    () => new Set(countries.filter((country) => country.has_details).map((country) => country.code)),
    [countries]
  );
  const names = useMemo(
    () => new Map(countries.map((country) => [country.code, country.name])),
    [countries]
  );

  if (loadError) {
    return (
      <div className="flex h-full items-center justify-center p-6 text-center text-sm text-white/70">
        <div>
          <p>{dict.fallback}</p>
          <button
            type="button"
            className="mt-4 rounded-full border border-white/20 px-4 py-2 text-white transition-colors hover:bg-white/10"
            onClick={() => setLoadError(false)}
          >
            {dict.retry}
          </button>
        </div>
      </div>
    );
  }

  return geojson ? (
    <GlobeIsland
      countries={geojson.features}
      activeCodes={activeCodes}
      names={names}
      locale={locale}
      hint={dict.selectHint}
      initialCode={visitor}
      wirePairs={wirePairs}
      ambient={ambient}
      className="relative size-full"
    />
  ) : (
    <p role="status" className="flex h-full items-center justify-center text-sm text-white/70">
      {dict.loading}
    </p>
  );
}
