// 국가 지표 섹션 — 종교·선교·박해 (공개 콘텐츠)
// 표시 원칙: 박해 지수는 출처·기준 연도 명시 (SECURITY.md §6)
import type {
  ReligionShare,
  MissionIndicator,
  PersecutionIndicator,
} from "@/lib/data-access/indicators/repository";

type Dict = {
  otherReligion: string;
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

// 교파·종파 → 상위 종교. 상위 비율에 이미 포함된 값이라 합산하면 안 된다.
const PARENT: Record<string, string> = {
  protestant: "christianity",
  catholic: "christianity",
  orthodox: "christianity",
  anglican: "christianity",
  sunni_islam: "islam",
  shia_islam: "islam",
  theravada_buddhism: "buddhism",
  mahayana_buddhism: "buddhism",
  tibetan_buddhism: "buddhism",
};

const BIBLE_LABELS: Record<string, { ko: string; en: string }> = {
  full: { ko: "성경 전체 번역", en: "Full Bible" },
  partial: { ko: "일부 번역", en: "Partial" },
  none: { ko: "번역 없음", en: "None" },
};

const ACCESS_LABELS: Record<string, { ko: string; en: string }> = {
  open: { ko: "가능", en: "Open" },
  restricted: { ko: "제한적", en: "Restricted" },
  closed: { ko: "불가", en: "Closed" },
};

// 5단계 눈금 — 색만이 아니라 채워진 칸 수와 글자로도 읽힌다
const LEVEL_STEPS = ["low", "moderate", "high", "very_high", "extreme"];
const STEP_COLORS = ["bg-[#7FA3BE]", "bg-[#D9B36C]", "bg-[#E0914E]", "bg-[#DB6B45]", "bg-[#D2453F]"];

const pick = (
  labels: Record<string, { ko: string; en: string }>,
  value: string,
  locale: string
) => labels[value]?.[locale as "ko" | "en"] ?? value;

function Source({
  dict,
  name,
  year,
  updatedAt,
}: {
  dict: Dict;
  name: string | null;
  year: number | null;
  updatedAt?: string | null;
}) {
  if (!name && !year) return null;
  return (
    <p className="mt-4 text-xs leading-relaxed text-white/60">
      {dict.source}: {name ?? "-"}
      {year && !name?.includes(String(year)) && ` · ${year}`}
      {updatedAt && ` · ${dict.updated} ${updatedAt.slice(0, 10)}`}
    </p>
  );
}

function Row({ label, value }: { label: string; value: React.ReactNode }) {
  return (
    <div className="flex items-baseline justify-between gap-4 border-b border-white/[0.07] py-2.5 last:border-0">
      <dt className="text-white/65">{label}</dt>
      <dd className="text-right font-medium tabular-nums text-white">{value}</dd>
    </div>
  );
}

const heading = "font-heading text-xl font-bold";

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

  const codes = new Set(religions.map((r) => r.code));
  const bySize = (a: ReligionShare, b: ReligionShare) => (b.percentage ?? 0) - (a.percentage ?? 0);
  const isChild = (r: ReligionShare) => codes.has(PARENT[r.code]);
  const roots = religions.filter((r) => !isChild(r)).sort(bySize);
  const rest = 100 - roots.reduce((sum, r) => sum + (r.percentage ?? 0), 0);
  const label = (code: string) =>
    CATEGORY_LABELS[code]?.[locale as "ko" | "en"] ?? code;

  return (
    <section>
      <h2 className={heading}>{dict.religion}</h2>
      <ul className="mt-4 flex flex-col gap-4 text-sm">
        {roots.map((root) => (
          <li key={root.code}>
            <ShareBar label={label(root.code)} value={root.percentage} />
            {religions
              .filter((r) => isChild(r) && PARENT[r.code] === root.code)
              .sort(bySize)
              .map((child) => (
                <div key={child.code} className="mt-2.5 pl-4">
                  <ShareBar label={label(child.code)} value={child.percentage} nested />
                </div>
              ))}
          </li>
        ))}
        {rest >= 1 && (
          <li className="flex justify-between text-white/60">
            <span>{dict.otherReligion}</span>
            <span className="tabular-nums">{Number(rest.toFixed(1))}%</span>
          </li>
        )}
      </ul>
    </section>
  );
}

function ShareBar({
  label,
  value,
  nested = false,
}: {
  label: string;
  value: number | null;
  nested?: boolean;
}) {
  return (
    <>
      <div className={`flex justify-between gap-4 ${nested ? "text-white/70" : "text-white"}`}>
        <span>{label}</span>
        <span className="font-medium tabular-nums">{value ?? "-"}%</span>
      </div>
      <div className={`mt-1.5 rounded-full bg-white/[0.07] ${nested ? "h-[3px]" : "h-1.5"}`} aria-hidden="true">
        <div
          className={`h-full rounded-full ${nested ? "bg-ice/55" : "bg-ice"}`}
          style={{ width: `${Math.min(100, value ?? 0)}%` }}
        />
      </div>
    </>
  );
}

export function MissionSection({
  indicator,
  locale,
  dict,
}: {
  indicator: MissionIndicator | null;
  locale: string;
  dict: Dict;
}) {
  if (!indicator) return null;
  const isKo = locale === "ko";
  return (
    <section>
      <h2 className={heading}>{dict.mission}</h2>
      <dl className="mt-2 text-sm">
        {indicator.unreached_people_groups != null && (
          <Row
            label={isKo ? "미전도 종족" : "Unreached groups"}
            value={indicator.unreached_people_groups.toLocaleString(locale)}
          />
        )}
        {indicator.evangelized_percent != null && (
          <Row label={isKo ? "복음화율" : "Evangelized"} value={`${indicator.evangelized_percent}%`} />
        )}
        {indicator.bible_translation_status && (
          <Row
            label={isKo ? "성경 번역 현황" : "Bible translation"}
            value={pick(BIBLE_LABELS, indicator.bible_translation_status, locale)}
          />
        )}
        {indicator.missionary_access && (
          <Row
            label={isKo ? "선교사 입국/활동" : "Missionary access"}
            value={pick(ACCESS_LABELS, indicator.missionary_access, locale)}
          />
        )}
      </dl>
      <Source dict={dict} name={indicator.source_name} year={indicator.reference_year} />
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

  return (
    <section>
      <h2 className={heading}>{dict.persecution}</h2>
      <dl className="mt-4 flex flex-col gap-4 text-sm">
        <Meter
          label={isKo ? "세계 박해 지수(WWL)" : "World Watch List"}
          note={indicator.wwl_rank != null ? `#${indicator.wwl_rank}` : null}
          level={indicator.wwl_level}
          locale={locale}
        />
        <Meter label={isKo ? "정부 규제" : "Government"} level={indicator.government_restrictions} locale={locale} />
        <Meter label={isKo ? "사회적 적대감" : "Social"} level={indicator.social_hostilities} locale={locale} />
      </dl>
      <Source
        dict={dict}
        name={indicator.source_name}
        year={indicator.reference_year}
        updatedAt={indicator.updated_at}
      />
    </section>
  );
}

function Meter({
  label,
  note,
  level,
  locale,
}: {
  label: string;
  note?: string | null;
  level: string | null;
  locale: string;
}) {
  if (!level) return null;
  const step = LEVEL_STEPS.indexOf(level);
  return (
    <div>
      <div className="flex items-baseline justify-between gap-4">
        <dt className="text-white/65">
          {label}
          {note && <span className="ml-2 tabular-nums text-white/85">{note}</span>}
        </dt>
        <dd className="font-medium text-white">{pick(LEVEL_LABELS, level, locale)}</dd>
      </div>
      <div className="mt-2 grid grid-cols-5 gap-1" aria-hidden="true">
        {LEVEL_STEPS.map((name, i) => (
          <span key={name} className={`h-1.5 rounded-full ${i <= step ? STEP_COLORS[step] : "bg-white/[0.08]"}`} />
        ))}
      </div>
    </div>
  );
}
