// globe-dashboard — 지구본 + 좌우 패널을 묶는 클라이언트 셸.
//
// 국가를 클릭하면 (1) 카메라가 그 국가로 이동하고 (2) 좌우 패널이 전역 통계에서
// 선택 국가 정보로 전환된다. "기도하기"는 기도제목 팝업을 띄운다.
// 패널 내용은 서버 액션 한 번으로 받아온다 (country-panel-actions).
"use client";

import { useCallback, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { X, Loader2, HeartHandshake, ArrowLeft } from "lucide-react";
import { GlobeIsland, type City } from "@/components/globe/globe-island";
import type { DisasterEvent } from "@/lib/data-access/disasters/gdacs";
import { GLOBE_CONFIG } from "@/components/globe/globe-config";
import { FlipClock } from "@/components/dashboard/flip-clock";
import { useVisitorCountry } from "./use-visitor-country";
import { getCountryPanel, type CountryPanelData } from "./country-panel-actions";
import type { Locale } from "@/lib/i18n";

export interface GlobeDashboardDict {
  globeHint: string;
  /** 선택 해제 */
  backToWorld: string;
  prayNow: string;
  prayerTopics: string;
  noTopics: string;
  capital: string;
  population: string;
  region: string;
  language: string;
  lifeExpectancy: string;
  literacy: string;
  government: string;
  loading: string;
  notPublished: string;
  urgent: string;
  openDetail: string;
  /** 기도제목이 아직 없는 국가용 안내 */
  silentPrayerHint: string;
  /** 재난 종류 표기 (EQ/FL/TC/WF/DR/VO/TS) */
  disasterTypes: Record<DisasterEvent["type"], string>;
  disastersNow: string;
}

/** 재난을 끌 때 넘길 빈 배열. 매번 새로 만들면 globe.gl이 레이어를 재생성한다. */
const EMPTY_DISASTERS: DisasterEvent[] = [];

export function GlobeDashboard({
  locale,
  dict,
  countries,
  activeCodes,
  cities,
  disasters,
  wirePairs,
  statsPanel,
  chartsPanel,
  children,
}: {
  locale: string;
  dict: GlobeDashboardDict;
  countries: never;
  activeCodes: Set<string>;
  cities: City[];
  disasters: DisasterEvent[];
  wirePairs: React.ComponentProps<typeof GlobeIsland>["wirePairs"];
  /** 국가 미선택 상태에서 좌측에 보여줄 전역 통계 */
  statsPanel: React.ReactNode;
  /** 국가 미선택 상태에서 우측에 보여줄 차트 */
  chartsPanel: React.ReactNode;
  /** 지구본 위에 겹칠 오버레이 (모바일 히어로, 라이브 카드 등) */
  children?: React.ReactNode;
}) {
  const router = useRouter();
  const [panel, setPanel] = useState<CountryPanelData | null>(null);
  const [missing, setMissing] = useState<string | null>(null);
  const [prayerOpen, setPrayerOpen] = useState(false);
  const [isPending, startTransition] = useTransition();
  // 접속 국가 — 지구본 첫 시점을 여기에 맞춘다
  const visitorCountry = useVisitorCountry();
  // 자연재해 레이어 on/off — 마커 100개는 화면을 꽤 덮는다. 끌 수 있어야 한다.
  const [showDisasters, setShowDisasters] = useState(true);

  const onCountryClick = useCallback(
    (code: string) => {
      setMissing(null);
      startTransition(async () => {
        const data = await getCountryPanel(code, locale as Locale);
        if (data) {
          setPanel(data);
        } else {
          // 게시되지 않은 국가 — 패널은 비우고 코드만 알려준다
          setPanel(null);
          setMissing(code.toUpperCase());
        }
      });
    },
    [locale]
  );

  const clear = () => {
    setPanel(null);
    setMissing(null);
    setPrayerOpen(false);
  };

  const selected = panel?.country;

  return (
    <div className="relative flex flex-1">
      <GlobeIsland
        countries={countries}
        activeCodes={activeCodes}
        locale={locale}
        hint={dict.globeHint}
        cities={cities}
        disasters={showDisasters ? disasters : EMPTY_DISASTERS}
        wirePairs={wirePairs}
        focusCode={selected?.code ?? null}
        initialCode={visitorCountry}
        onCountryClick={onCountryClick}
        className="absolute inset-0 h-full w-full"
      />

      {/* ── 좌측 패널 ── */}
      <aside className="pointer-events-none absolute left-0 top-0 z-10 hidden h-full w-72 flex-col gap-3 overflow-y-auto p-3 lg:flex">
        {selected ? (
          <CountryCard
            country={selected}
            details={panel.details}
            dict={dict}
            onClear={clear}
          />
        ) : (
          statsPanel
        )}

        {missing && (
          <div className="panel pointer-events-auto p-4">
            <p className="panel-label">{missing}</p>
            <p className="mt-1 text-sm text-white/70">{dict.notPublished}</p>
          </div>
        )}

        {isPending && (
          <div className="panel pointer-events-auto flex items-center gap-2 p-3">
            <Loader2 className="h-4 w-4 animate-spin text-white/60" />
            <span className="text-sm text-white/60">{dict.loading}</span>
          </div>
        )}
      </aside>

      {/* ── 우측 패널 ── */}
      <aside className="pointer-events-none absolute right-0 top-0 z-10 hidden h-full w-72 flex-col gap-3 overflow-y-auto p-3 lg:flex">
        {selected ? (
          <>
            <PrayerCard
              topicCount={panel.topics.length}
              dict={dict}
              onPray={() => setPrayerOpen(true)}
              onDetail={() =>
                router.push(`/${locale}/world/${selected.code.toLowerCase()}`)
              }
            />

            {panel.details?.socialNote && (
              <div className="panel pointer-events-auto p-4">
                <p className="text-sm leading-relaxed text-white/70">
                  {panel.details.socialNote}
                </p>
              </div>
            )}
          </>
        ) : (
          chartsPanel
        )}
      </aside>

      {/* 하단 줄 — 현지 시각 + 재난 범례.
          좌우 aside는 화면 전체 높이를 차지하므로 구석에 두면 국가 카드와 겹친다.
          가운데 한 줄로 묶어 두면 어느 상태에서도 부딪히지 않는다. */}
      <div className="pointer-events-none absolute bottom-3 left-1/2 z-10 flex -translate-x-1/2 flex-col items-center gap-2.5">
        <FlipClock locale={locale} />
        {disasters.length > 0 && !selected && (
          <DisasterLegend
            disasters={disasters}
            labels={dict.disasterTypes}
            title={dict.disastersNow}
            on={showDisasters}
            onToggle={() => setShowDisasters((v) => !v)}
          />
        )}
      </div>

      {/* 모바일 바텀시트 — 좌우 패널은 lg 전용이라, 모바일에서 국가를 눌러도
          아무것도 안 보이던 문제를 메운다 (로드맵 원칙: 모바일 우선). */}
      {selected && (
        <div className="pointer-events-auto absolute inset-x-0 bottom-0 z-20 flex max-h-[62%] flex-col gap-3 overflow-y-auto p-3 lg:hidden">
          <CountryCard
            country={selected}
            details={panel.details}
            dict={dict}
            onClear={clear}
          />
          <PrayerCard
            topicCount={panel.topics.length}
            dict={dict}
            onPray={() => setPrayerOpen(true)}
            onDetail={() =>
              router.push(`/${locale}/world/${selected.code.toLowerCase()}`)
            }
          />
        </div>
      )}

      {/* 지구본 위 오버레이 (모바일 히어로 · 라이브 카드) — 국가 선택 중엔 비운다 */}
      {!selected && children}

      {/* ── 기도제목 팝업 ── */}
      {prayerOpen && selected && (
        <PrayerModal
          flag={selected.emoji_flag}
          name={selected.name}
          topics={panel.topics}
          dict={dict}
          onClose={() => setPrayerOpen(false)}
          onStart={() => router.push(`/${locale}/pray/${selected.code.toLowerCase()}`)}
        />
      )}
    </div>
  );
}

/** 선택 국가 요약 — 데스크톱 좌측 패널과 모바일 바텀시트가 공유한다. */
function CountryCard({
  country,
  details,
  dict,
  onClear,
}: {
  country: CountryPanelData["country"];
  details: CountryPanelData["details"];
  dict: GlobeDashboardDict;
  onClear: () => void;
}) {
  return (
    <div className="panel pointer-events-auto flex flex-col gap-3 p-4">
      <div className="flex items-start gap-3">
        <span className="text-4xl leading-none">{country.emoji_flag ?? "🏳️"}</span>
        <div className="min-w-0 flex-1">
          <p className="truncate text-lg font-semibold text-white">{country.name}</p>
          <p className="panel-label">{country.code}</p>
        </div>
        <button
          onClick={onClear}
          aria-label={dict.backToWorld}
          className="rounded-lg p-1 text-white/50 transition-colors hover:bg-white/10 hover:text-white"
        >
          <ArrowLeft className="h-4 w-4" />
        </button>
      </div>

      <dl className="flex flex-col gap-2 text-sm">
        <Row label={dict.capital} value={country.capital} />
        <Row label={dict.population} value={country.population?.toLocaleString() ?? null} />
        <Row
          label={dict.region}
          value={[country.region, country.subregion].filter(Boolean).join(" · ") || null}
        />
        <Row label={dict.language} value={details?.officialLanguage ?? null} />
        <Row label={dict.government} value={details?.governmentType ?? null} />
        <Row
          label={dict.lifeExpectancy}
          value={details?.lifeExpectancy ? `${details.lifeExpectancy}` : null}
        />
        <Row
          label={dict.literacy}
          value={details?.literacyRate ? `${details.literacyRate}%` : null}
        />
      </dl>
    </div>
  );
}

/** 기도제목 수 + 기도하기. 기도제목이 없는 166개국에서는 조용한 기도를 권한다. */
function PrayerCard({
  topicCount,
  dict,
  onPray,
  onDetail,
}: {
  topicCount: number;
  dict: GlobeDashboardDict;
  onPray: () => void;
  onDetail: () => void;
}) {
  return (
    <div className="panel pointer-events-auto flex flex-col gap-3 p-4">
      <p className="panel-label">{dict.prayerTopics}</p>
      {topicCount > 0 ? (
        <p className="panel-value text-[2rem] font-semibold leading-none text-white">
          {topicCount}
        </p>
      ) : (
        <p className="text-sm leading-relaxed text-white/60">{dict.silentPrayerHint}</p>
      )}
      <button
        onClick={onPray}
        className="mt-1 inline-flex items-center justify-center gap-2 rounded-xl border border-white/15 bg-white/10 px-4 py-2.5 text-sm font-medium text-white transition-colors hover:bg-white/20"
      >
        <HeartHandshake className="h-4 w-4" />
        {dict.prayNow}
      </button>
      <button
        onClick={onDetail}
        className="text-xs text-white/50 underline-offset-2 transition-colors hover:text-white/80 hover:underline"
      >
        {dict.openDetail}
      </button>
    </div>
  );
}

function Row({ label, value }: { label: string; value: string | null }) {
  if (!value) return null;
  return (
    <div className="flex items-baseline justify-between gap-3">
      <dt className="panel-label shrink-0">{label}</dt>
      <dd className="panel-value truncate text-right text-white/85">{value}</dd>
    </div>
  );
}

function PrayerModal({
  flag,
  name,
  topics,
  dict,
  onClose,
  onStart,
}: {
  flag: string | null;
  name: string;
  topics: CountryPanelData["topics"];
  dict: GlobeDashboardDict;
  onClose: () => void;
  onStart: () => void;
}) {
  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm"
      onClick={onClose}
      role="presentation"
    >
      <div
        className="panel pointer-events-auto flex max-h-[80vh] w-full max-w-lg flex-col gap-4 p-6"
        onClick={(e) => e.stopPropagation()}
        role="dialog"
        aria-modal="true"
        aria-label={`${name} ${dict.prayerTopics}`}
      >
        <div className="flex items-start gap-3">
          <span className="text-3xl leading-none">{flag ?? "🏳️"}</span>
          <div className="min-w-0 flex-1">
            <p className="text-lg font-semibold text-white">{name}</p>
            <p className="panel-label">{dict.prayerTopics}</p>
          </div>
          <button
            onClick={onClose}
            aria-label="Close"
            className="rounded-lg p-1 text-white/50 transition-colors hover:bg-white/10 hover:text-white"
          >
            <X className="h-4 w-4" />
          </button>
        </div>

        {topics.length === 0 ? (
          <p className="text-sm text-white/60">{dict.noTopics}</p>
        ) : (
          <ul className="flex flex-col gap-3 overflow-y-auto">
            {topics.map((t) => (
              <li
                key={t.id}
                className="rounded-xl border border-white/10 bg-white/[0.04] p-3.5"
              >
                <div className="flex items-center gap-2">
                  <span className="panel-label">{t.category}</span>
                  {t.is_urgent && (
                    <span className="rounded-full bg-red-500/20 px-2 py-0.5 text-[10px] font-semibold text-red-300">
                      {dict.urgent}
                    </span>
                  )}
                </div>
                <p className="mt-1.5 font-medium text-white">{t.title}</p>
                {t.body && (
                  <p className="mt-1 text-sm leading-relaxed text-white/65">{t.body}</p>
                )}
              </li>
            ))}
          </ul>
        )}

        <button
          onClick={onStart}
          className="inline-flex items-center justify-center gap-2 rounded-xl border border-white/15 bg-white/10 px-4 py-3 text-sm font-medium text-white transition-colors hover:bg-white/20"
        >
          <HeartHandshake className="h-4 w-4" />
          {dict.prayNow}
        </button>
      </div>
    </div>
  );
}

/**
 * 진행 중 재난 범례 겸 on/off 스위치.
 * points를 병합해 개별 툴팁이 없으므로 색 키가 반드시 필요하고,
 * 마커가 화면을 덮을 때 끌 수 있어야 한다.
 */
function DisasterLegend({
  disasters,
  labels,
  title,
  on,
  onToggle,
}: {
  disasters: DisasterEvent[];
  labels: Record<DisasterEvent["type"], string>;
  title: string;
  on: boolean;
  onToggle: () => void;
}) {
  const counts = new Map<DisasterEvent["type"], number>();
  for (const d of disasters) counts.set(d.type, (counts.get(d.type) ?? 0) + 1);
  const rows = [...counts.entries()].sort((a, b) => b[1] - a[1]);

  return (
    <div className="panel hidden items-center gap-3 px-4 py-2.5 lg:flex">
      {/* 감싸는 쪽이 pointer-events-none이라 버튼에서 다시 켜 준다 */}
      <button
        type="button"
        onClick={onToggle}
        aria-pressed={on}
        className="pointer-events-auto flex shrink-0 items-center gap-2 rounded-lg border border-white/10 px-2.5 py-1 text-xs text-white/75 transition-colors hover:border-white/25 hover:text-white"
      >
        <span
          className={`h-1.5 w-6 rounded-full transition-colors ${
            on ? "bg-sky-400/80" : "bg-white/20"
          }`}
        />
        {title}
      </button>

      {on && (
        <div className="flex flex-wrap items-center gap-x-3.5 gap-y-1.5">
          {rows.map(([type, n]) => (
            <span key={type} className="flex items-center gap-1.5 text-xs text-white/75">
              <span
                className="h-2 w-2 rounded-full"
                style={{ background: GLOBE_CONFIG.disasters.colors[type] }}
              />
              {labels[type]}
              <span className="panel-value text-white/50">{n}</span>
            </span>
          ))}
        </div>
      )}
    </div>
  );
}
