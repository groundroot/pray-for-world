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
  christianity: { ko: "기독교 (전체)", en: "Christianity (Total)" },
  protestant: { ko: "개신교 (복음주의/오순절 등)", en: "Protestant" },
  catholic: { ko: "로마 가톨릭", en: "Roman Catholic" },
  orthodox: { ko: "동방 정교회", en: "Eastern Orthodox" },
  anglican: { ko: "성공회", en: "Anglican" },
  islam: { ko: "이슬람 (전체)", en: "Islam (Total)" },
  sunni_islam: { ko: "수니파 이슬람", en: "Sunni Islam" },
  shia_islam: { ko: "시아파 이슬람", en: "Shia Islam" },
  hinduism: { ko: "힌두교", en: "Hinduism" },
  buddhism: { ko: "불교 (전체)", en: "Buddhism (Total)" },
  theravada_buddhism: { ko: "상좌부 불교", en: "Theravada Buddhism" },
  mahayana_buddhism: { ko: "대승 불교", en: "Mahayana Buddhism" },
  tibetan_buddhism: { ko: "티베트 불교", en: "Tibetan Buddhism" },
  traditional: { ko: "전통 종교 / 민족 신앙", en: "Traditional / Folk" },
  folk_religion: { ko: "토착 신앙 / 샤머니즘", en: "Folk Religion" },
  non_religious: { ko: "무종교 / 무신론", en: "Non-religious / Atheist" },
  other: { ko: "기타 종교", en: "Other" },
};

const LEVEL_LABELS: Record<string, { ko: string; en: string }> = {
  extreme: { ko: "최고", en: "Extreme" },
  very_high: { ko: "매우 높음", en: "Very high" },
  high: { ko: "높음", en: "High" },
  moderate: { ko: "중간", en: "Moderate" },
  low: { ko: "낮음", en: "Low" },
  none: { ko: "없음", en: "None" },
};

// 박해 레벨 색상 배지 (worldmonitor CII 색상 스케일 참고 — 위험도 그라데이션)
const LEVEL_BADGE: Record<string, { bg: string; text: string; dot: string }> = {
  extreme: { bg: "bg-red-950/50", text: "text-red-300", dot: "bg-red-500" },
  very_high: { bg: "bg-orange-950/50", text: "text-orange-300", dot: "bg-orange-500" },
  high: { bg: "bg-amber-950/50", text: "text-amber-300", dot: "bg-amber-500" },
  moderate: { bg: "bg-yellow-950/40", text: "text-yellow-200", dot: "bg-yellow-400" },
  low: { bg: "bg-emerald-950/40", text: "text-emerald-300", dot: "bg-emerald-400" },
  none: { bg: "bg-slate-800/50", text: "text-slate-300", dot: "bg-slate-400" },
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
  locale,
  dict,
}: {
  indicator: MissionIndicator | null;
  locale?: string;
  dict: Dict;
}) {
  if (!indicator) return null;
  const isKo = locale === "ko";
  return (
    <section className="mt-8">
      <h2 className="mb-4 text-xl font-semibold">{dict.mission}</h2>
      <div className="rounded-lg border bg-card p-4">
        <ul className="flex flex-col gap-2 text-sm">
          {indicator.unreached_people_groups != null && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">
                {isKo ? "미전도 종족" : "Unreached groups"}
              </span>
              <span>{indicator.unreached_people_groups}</span>
            </li>
          )}
          {indicator.evangelized_percent != null && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">
                {isKo ? "복음화율" : "Evangelized"}
              </span>
              <span>{indicator.evangelized_percent}%</span>
            </li>
          )}
          {indicator.bible_translation_status && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">
                {isKo ? "성경 번역 현황" : "Bible translation"}
              </span>
              <span>{indicator.bible_translation_status}</span>
            </li>
          )}
          {indicator.missionary_access && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">
                {isKo ? "선교사 입국/활동" : "Missionary access"}
              </span>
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
  const isKo = locale === "ko";
  const levelLabel = (v: string | null) =>
    (v && LEVEL_LABELS[v]?.[locale as "ko" | "en"]) ?? v ?? "-";

  return (
    <section className="mt-8">
      <h2 className="mb-4 text-xl font-semibold">{dict.persecution}</h2>
      <div className="rounded-lg border bg-card p-4">
        {indicator.wwl_level && (
          <div className="mb-3 flex items-center justify-between">
            <span className="flex items-center gap-2">
              <span
                className={`rounded-full px-3 py-1 text-sm font-semibold ${LEVEL_BADGE[indicator.wwl_level]?.bg ?? "bg-slate-800/50"} ${LEVEL_BADGE[indicator.wwl_level]?.text ?? "text-slate-300"}`}
              >
                {levelLabel(indicator.wwl_level)}
              </span>
              <span
                className={`h-2 w-2 rounded-full ${LEVEL_BADGE[indicator.wwl_level]?.dot ?? "bg-slate-400"}`}
              />
            </span>
            {indicator.wwl_rank != null && (
              <span className="text-sm text-muted-foreground">
                {isKo ? `세계 박해 순위(WWL) #${indicator.wwl_rank}` : `WWL Rank #${indicator.wwl_rank}`}
              </span>
            )}
          </div>
        )}
        <ul className="flex flex-col gap-2 text-sm">
          {indicator.government_restrictions && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">
                {isKo ? "정부 규제" : "Government"}
              </span>
              <span>{levelLabel(indicator.government_restrictions)}</span>
            </li>
          )}
          {indicator.social_hostilities && (
            <li className="flex justify-between">
              <span className="text-muted-foreground">
                {isKo ? "사회적 적대감" : "Social"}
              </span>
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
