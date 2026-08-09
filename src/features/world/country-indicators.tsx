// 국가 지표 섹션 — 종교·선교·박해 (공개 콘텐츠)
// 표시 원칙: 박해 지수는 출처·기준 연도 명시 (SECURITY.md §6)
import type {
  ReligionShare,
  MissionIndicator,
  PersecutionIndicator,
} from "@/lib/data-access/indicators/repository";

type Dict = {
  religion: string;
  mission: string;
  persecution: string;
  source: string;
  updated: string;
  noData: string;
};

const CATEGORY_LABELS: Record<string, { ko: string; en: string }> = {
  christianity: { ko: "기독교", en: "Christianity" },
  islam: { ko: "이슬람", en: "Islam" },
  hinduism: { ko: "힌두교", en: "Hinduism" },
  buddhism: { ko: "불교", en: "Buddhism" },
  traditional: { ko: "전통 종교", en: "Traditional" },
  non_religious: { ko: "무종교", en: "Non-religious" },
  other: { ko: "기타", en: "Other" },
};

const LEVEL_LABELS: Record<string, { ko: string; en: string }> = {
  extreme: { ko: "최고", en: "Extreme" },
  very_high: { ko: "매우 높음", en: "Very high" },
  high: { ko: "높음", en: "High" },
  moderate: { ko: "중간", en: "Moderate" },
  low: { ko: "낮음", en: "Low" },
  none: { ko: "없음", en: "None" },
};

export function ReligionSection({
  religions,
  locale,
  dict,
}: {
  religions: ReligionShare[];
  locale: string;
  dict: Dict;
}) {
  if (religions.length === 0) return null;
  return (
    <section className="mt-8">
      <h2 className="mb-4 text-xl font-semibold">{dict.religion}</h2>
      <ul className="flex flex-col gap-2">
        {religions.map((r) => {
          const label = CATEGORY_LABELS[r.code]?.[locale as "ko" | "en"] ?? r.code;
          return (
            <li
              key={r.code}
              className="flex items-center justify-between rounded-lg border bg-card p-3"
            >
              <span>{label}</span>
              <span className="font-medium">{r.percentage}%</span>
            </li>
          );
        })}
      </ul>
    </section>
  );
}

export function MissionSection({
  indicator,
  dict,
}: {
  indicator: MissionIndicator | null;
  dict: Dict;
}) {
  if (!indicator) return null;
  return (
    <section className="mt-8">
      <h2 className="mb-4 text-xl font-semibold">{dict.mission}</h2>
      <div className="rounded-lg border bg-card p-4">
        <ul className="flex flex-col gap-2 text-sm">
          {indicator.unreached_people_groups != null && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">Unreached groups</span>
              <span>{indicator.unreached_people_groups}</span>
            </li>
          )}
          {indicator.evangelized_percent != null && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">Evangelized</span>
              <span>{indicator.evangelized_percent}%</span>
            </li>
          )}
          {indicator.bible_translation_status && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">Bible translation</span>
              <span>{indicator.bible_translation_status}</span>
            </li>
          )}
          {indicator.missionary_access && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">Missionary access</span>
              <span>{indicator.missionary_access}</span>
            </li>
          )}
        </ul>
        {(indicator.source_name || indicator.reference_year) && (
          <p className="mt-3 text-xs text-muted-foreground">
            {dict.source}: {indicator.source_name ?? "-"}
            {indicator.reference_year && ` · ${indicator.reference_year}`}
          </p>
        )}
      </div>
    </section>
  );
}

export function PersecutionSection({
  indicator,
  locale,
  dict,
}: {
  indicator: PersecutionIndicator | null;
  locale: string;
  dict: Dict;
}) {
  if (!indicator) return null;
  const levelLabel = (v: string | null) =>
    (v && LEVEL_LABELS[v]?.[locale as "ko" | "en"]) ?? v ?? "-";

  return (
    <section className="mt-8">
      <h2 className="mb-4 text-xl font-semibold">{dict.persecution}</h2>
      <div className="rounded-lg border bg-card p-4">
        {indicator.wwl_level && (
          <div className="mb-3 flex items-center justify-between">
            <span className="font-medium">{levelLabel(indicator.wwl_level)}</span>
            {indicator.wwl_rank != null && (
              <span className="text-sm text-muted-foreground">
                WWL Rank #{indicator.wwl_rank}
              </span>
            )}
          </div>
        )}
        <ul className="flex flex-col gap-2 text-sm">
          {indicator.government_restrictions && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">Government</span>
              <span>{levelLabel(indicator.government_restrictions)}</span>
            </li>
          )}
          {indicator.social_hostilities && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">Social</span>
              <span>{levelLabel(indicator.social_hostilities)}</span>
            </li>
          )}
        </ul>
        {(indicator.source_name || indicator.reference_year) && (
          <p className="mt-3 text-xs text-muted-foreground">
            {dict.source}: {indicator.source_name ?? "-"}
            {indicator.reference_year && ` · ${indicator.reference_year}`}
          </p>
        )}
      </div>
    </section>
  );
}
