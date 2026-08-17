// /[locale]/admin/content — 콘텐츠 게시 관리 (에디터/관리자 전용)
// draft → published 전환 (SECURITY.md §6: 초안 → 검토 → 게시)
import { createAdminClient } from "@/lib/supabase/admin";
import { requireEditor } from "@/lib/auth";
import { getDictionary } from "@/lib/i18n/dictionaries";
import { PublishButtons } from "@/features/content/publish-buttons";
import type { Locale } from "@/lib/i18n";

export const dynamic = "force-dynamic"; // 매 방문 최신 draft 확인

export default async function AdminContentPage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  await requireEditor(locale as Locale);
  const dict = await getDictionary(locale as Locale);
  const admin = createAdminClient();

  const [detailRows, geoRows] = await Promise.all([
    admin
      .from("country_details")
      .select(
        `id, country_id, reference_year, source_id,
         countries(code, emoji_flag, country_translations(name))`
      )
      .is("published_at", null)
      .order("updated_at", { ascending: false }),
    admin
      .from("country_geo")
      .select(
        `id, country_id, reference_year,
         countries(code, emoji_flag, country_translations(name))`
      )
      .is("published_at", null)
      .order("updated_at", { ascending: false }),
  ]);

  const rows = (detailRows.data ?? []) as unknown as Array<{
    id: string;
    country_id: string;
    reference_year: number | null;
    countries: {
      code: string;
      emoji_flag: string | null;
      country_translations: Array<{ name: string; locale: string }>;
    } | null;
  }>;
  const geos = (geoRows.data ?? []) as unknown as Array<{
    id: string;
    country_id: string;
    reference_year: number | null;
    countries: {
      code: string;
      emoji_flag: string | null;
      country_translations: Array<{ name: string; locale: string }>;
    } | null;
  }>;

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 py-6 pb-24">
      <h1 className="mb-2 text-2xl font-semibold">{dict.admin.contentTitle}</h1>
      <p className="mb-6 text-sm text-muted-foreground">{dict.admin.contentSubtitle}</p>

      <section className="mb-8">
        <h2 className="mb-3 text-lg font-semibold">{dict.admin.countryDetails}</h2>
        {rows.length === 0 ? (
          <p className="text-muted-foreground">{dict.admin.nothingToReview}</p>
        ) : (
          <ul className="flex flex-col gap-2">
            {rows.map((row) => (
              <li
                key={row.id}
                className="flex items-center justify-between rounded-lg border bg-card p-3"
              >
                <div className="flex items-center gap-3">
                  <span className="text-2xl">{row.countries?.emoji_flag}</span>
                  <div>
                    <p className="font-medium">
                      {pickName(row.countries?.country_translations, locale)}
                    </p>
                    <p className="text-xs text-muted-foreground">
                      {row.countries?.code}
                      {row.reference_year ? ` · ${row.reference_year}` : ""}
                    </p>
                  </div>
                </div>
                <PublishButtons
                  locale={locale}
                  type="detail"
                  id={row.id}
                  countryCode={row.countries?.code ?? ""}
                  label={dict.admin.publish}
                />
              </li>
            ))}
          </ul>
        )}
      </section>

      <section>
        <h2 className="mb-3 text-lg font-semibold">{dict.admin.countryMaps}</h2>
        {geos.length === 0 ? (
          <p className="text-muted-foreground">{dict.admin.nothingToReview}</p>
        ) : (
          <ul className="flex flex-col gap-2">
            {geos.map((row) => (
              <li
                key={row.id}
                className="flex items-center justify-between rounded-lg border bg-card p-3"
              >
                <div className="flex items-center gap-3">
                  <span className="text-2xl">{row.countries?.emoji_flag}</span>
                  <div>
                    <p className="font-medium">
                      {pickName(row.countries?.country_translations, locale)}
                    </p>
                    <p className="text-xs text-muted-foreground">
                      {row.countries?.code}
                    </p>
                  </div>
                </div>
                <PublishButtons
                  locale={locale}
                  type="geo"
                  id={row.id}
                  countryCode={row.countries?.code ?? ""}
                  label={dict.admin.publish}
                />
              </li>
            ))}
          </ul>
        )}
      </section>
    </main>
  );
}

function pickName(
  translations?: Array<{ name: string; locale: string }>,
  locale?: string
): string {
  const list = translations ?? [];
  return (
    list.find((t) => t.locale === locale)?.name ??
    list.find((t) => t.locale === "en")?.name ??
    list[0]?.name ??
    ""
  );
}
