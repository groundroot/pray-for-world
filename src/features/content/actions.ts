// content actions — 콘텐츠 게시 (에디터 전용)
"use server";

import { revalidatePath } from "next/cache";
import { createAdminClient } from "@/lib/supabase/admin";
import { requireEditor } from "@/lib/auth";
import type { Locale } from "@/lib/i18n";

/**
 * draft 상태의 country_details를 published로 전환.
 * SECURITY.md §5: service role 사용 전 반드시 role 재조회 (requireEditor).
 */
export async function publishCountryDetail(
  locale: Locale,
  detailId: string,
  countryCode: string
) {
  await requireEditor(locale);

  const admin = createAdminClient();
  const { error } = await admin
    .from("country_details")
    .update({ published_at: new Date().toISOString() })
    .eq("id", detailId)
    .eq("published_at", null); // 이미 게시된 행은 건드리지 않음 (멱등)

  if (error) throw new Error("Failed to publish country detail");

  revalidatePath(`/${locale}/world/${countryCode.toLowerCase()}`);
}

/**
 * draft 상태의 country_geo를 published로 전환.
 */
export async function publishCountryGeo(
  locale: Locale,
  geoId: string,
  countryCode: string
) {
  await requireEditor(locale);

  const admin = createAdminClient();
  const { error } = await admin
    .from("country_geo")
    .update({ published_at: new Date().toISOString() })
    .eq("id", geoId)
    .eq("published_at", null);

  if (error) throw new Error("Failed to publish country geo");

  revalidatePath(`/${locale}/world/${countryCode.toLowerCase()}`);
}
