// /[locale]/dashboard — My Prayer Dashboard (로그인 필수)
import type { Metadata } from "next";
import { createClient } from "@/lib/supabase/server";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { requireUser } from "@/lib/auth";
import { PrayerDashboard } from "@/features/dashboard/prayer-dashboard";
import {
  getDashboardStats,
  getPrayedCountryCodes,
  getRecentSessions,
} from "@/lib/data-access/dashboard/repository";
import { homeCountry } from "@/lib/geo/home-country";
import { getRequestCountry } from "@/lib/geo/request-country";
import type { Locale } from "@/lib/i18n";

export const metadata: Metadata = { title: "My Prayer" };

export default async function DashboardPage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  // requireUser는 세션 조회를 한다 — 두 번 부르면 왕복이 두 번이다
  const user = await requireUser(locale as Locale);
  const dict = await getDictionary(locale as Locale);
  const supabase = await createClient();

  const { data: profile } = await supabase
    .from("profiles")
    .select("timezone")
    .eq("id", user.id)
    .single();
  const timezone = profile?.timezone ?? "UTC";

  const [stats, recent, prayedCodes, requestCountry] = await Promise.all([
    getDashboardStats(supabase, user.id, timezone),
    getRecentSessions(supabase, user.id, locale as Locale),
    getPrayedCountryCodes(supabase, user.id),
    getRequestCountry(),
  ]);

  return (
    <PrayerDashboard
      locale={locale}
      dict={dict}
      stats={stats}
      recent={recent}
      prayedCodes={prayedCodes}
      homeCode={requestCountry ?? homeCountry(locale)}
      timezone={timezone}
    />
  );
}
