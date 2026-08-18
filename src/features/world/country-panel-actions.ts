// country-panel-actions — 지구본에서 국가를 클릭했을 때 패널에 채울 정보를 한 번에 가져온다.
//
// 국가 상세 페이지(/world/[code])가 쓰는 것과 같은 리포지토리를 재사용한다.
// 클릭마다 왕복 3번을 내지 않도록 하나의 액션으로 묶었다.
"use server";

import { createClient } from "@/lib/supabase/server";
import { getCountryByCode, type CountryDetail } from "@/lib/data-access/countries/repository";
import {
  getCountryDetails,
  type CountryDetailInfo,
} from "@/lib/data-access/country-details/repository";
import {
  getPrayerTopicsByCountry,
  type PrayerTopicSummary,
} from "@/lib/data-access/prayer-topics/repository";
import type { Locale } from "@/lib/i18n";

export interface CountryPanelData {
  country: CountryDetail;
  details: CountryDetailInfo | null;
  topics: PrayerTopicSummary[];
}

/** 지구본 클릭 → 패널용 국가 정보. 미게시/미존재 국가는 null. */
export async function getCountryPanel(
  code: string,
  locale: Locale
): Promise<CountryPanelData | null> {
  const supabase = await createClient();

  const country = await getCountryByCode(supabase, code.toUpperCase(), locale);
  if (!country) return null;

  // 상세와 기도제목은 없어도 패널은 떠야 한다 — 실패를 삼키고 빈 값으로 둔다
  const [details, topics] = await Promise.all([
    getCountryDetails(supabase, country.id, locale).catch(() => null),
    getPrayerTopicsByCountry(supabase, country.code, locale).catch(() => []),
  ]);

  return { country, details, topics };
}
