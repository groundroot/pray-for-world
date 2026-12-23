// 기도 타이머 — 클라이언트 상태, 오프라인 동작 (MVP 오프라인 범위)
// 밤에 잠긴 나라가 기도하는 동안 천천히 밝아진다. Silent / Read 모드 토글 지원.
"use client";

import { useActionState, useEffect, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { Check } from "lucide-react";
import { Horizon } from "@/components/horizon";
import { savePrayerSession } from "@/features/prayer/actions";
import { DURATION_MAX, DURATION_MIN } from "@/features/prayer/schemas";
import { cn } from "@/lib/utils";
import type { PrayerMode } from "@/types/database";

type PrayerTopic = {
  id: string;
  title: string;
  body: string | null;
};

type Dict = {
  forNation: string;
  modeLabel: string;
  noTopics: string;
  silent: string;
  read: string;
  start: string;
  finish: string;
  finishAndSave: string;
  saving: string;
  saved: string;
  saveFailed: string;
  retry: string;
  continue: string;
  elapsed: string;
};

const MODES: PrayerMode[] = ["silent", "read"];

const goldButton =
  "inline-flex h-14 items-center justify-center rounded-full bg-accent px-10 text-base font-semibold text-accent-foreground transition-colors hover:bg-[#F2C875] disabled:opacity-60";
const lineButton =
  "inline-flex h-14 items-center justify-center rounded-full border border-white/35 bg-background/70 px-10 text-base text-white transition-colors hover:border-white/70";

function formatTime(seconds: number) {
  const h = Math.floor(seconds / 3600);
  const m = Math.floor((seconds % 3600) / 60);
  const s = seconds % 60;
  return (h > 0 ? [h, m, s] : [m, s]).map((n) => String(n).padStart(2, "0")).join(":");
}

/** 1초씩 더하면 화면이 잠긴 동안의 기도가 사라진다. 항상 시각의 차이로 센다. */
function secondsBetween(start: Date, end: Date) {
  const seconds = Math.floor((end.getTime() - start.getTime()) / 1000);
  return Math.min(DURATION_MAX, Math.max(0, seconds));
}

export function PrayerTimer({
  locale,
  countryCode,
  countryName,
  countryId,
  mode: initialMode,
  topics,
  dict,
}: {
  locale: string;
  countryCode: string;
  countryName: string;
  countryId: string;
  mode: PrayerMode;
  topics: PrayerTopic[];
  dict: Dict;
}) {
  const router = useRouter();
  const [mode, setMode] = useState<PrayerMode>(initialMode);
  const [elapsed, setElapsed] = useState(0);
  const [startedAt, setStartedAt] = useState<Date | null>(null);
  const [endedAt, setEndedAt] = useState<Date | null>(null);
  const [clientId, setClientId] = useState<string | null>(null);
  const [saveState, formAction, saving] = useActionState(savePrayerSession, {
    status: "idle",
  });

  const finished = endedAt !== null;
  const isRunning = startedAt !== null && !finished;
  const saved = saveState.status === "saved";
  const failed = saveState.status === "error" && !saving;

  const reading = mode === "read" && !finished;

  // 모드 전환 (기도 시작 전에만)
  const switchMode = (next: PrayerMode) => {
    setMode(next);
    router.replace(`/${locale}/pray/${countryCode.toLowerCase()}?mode=${next}`, {
      scroll: false,
    });
  };

  const startPrayer = () => {
    setStartedAt(new Date());
    setClientId(crypto.randomUUID());
  };

  useEffect(() => {
    if (!startedAt || endedAt) return;
    const timer = setInterval(
      () => setElapsed(secondsBetween(startedAt, new Date())),
      1000
    );
    return () => clearInterval(timer);
  }, [startedAt, endedAt]);

  // 종료 시각과 기도 시간을 함께 확정한다 (서버가 둘의 일치를 검증한다)
  const finishPrayer = () => {
    if (!startedAt) return;
    const seconds = Math.max(DURATION_MIN, secondsBetween(startedAt, new Date()));
    setElapsed(seconds);
    setEndedAt(new Date(startedAt.getTime() + seconds * 1000));
  };

  // 처음 몇 분에 가장 많이 밝아지고, 저장하면 완전히 동이 튼다
  const light = saved ? 1 : 1 - Math.exp(-elapsed / 240);
  const shape = `url(/maps/shape-${countryCode.toLowerCase()}.svg) center / contain no-repeat`;

  return (
    <div
      data-praying={isRunning}
      className={cn(
        "relative flex flex-1 flex-col items-center px-4 pt-[4dvh] text-center",
        reading ? "pb-[14dvh]" : "pb-[24dvh]"
      )}
    >
      <Horizon dawn={Math.max(0.001, light)} priority className={cn("fixed", reading ? "h-[24dvh]" : "h-[40dvh] min-h-[280px]")} />

      <div className="relative flex w-full max-w-xl flex-1 flex-col items-center">
        <div
          aria-hidden="true"
          className={cn("w-full bg-ice/25", reading ? "h-16 md:h-20" : "h-[clamp(7rem,22dvh,13rem)]")}
          style={{ mask: shape, WebkitMask: shape }}
        >
          <div
            className="size-full bg-accent transition-opacity duration-1000 ease-linear"
            style={{ opacity: light }}
          />
        </div>

        <h1 className="mt-6 font-heading text-4xl font-bold leading-tight md:text-5xl">{countryName}</h1>
        <p className="mt-2 text-white/80">{dict.forNation}</p>

        {!startedAt && (
          <div role="group" aria-label={dict.modeLabel} className="mt-6 flex rounded-full border border-white/20 bg-background/70 p-1">
            {MODES.map((value) => (
              <button
                key={value}
                type="button"
                aria-pressed={mode === value}
                onClick={() => switchMode(value)}
                className={cn(
                  "h-11 rounded-full px-5 text-sm transition-colors",
                  mode === value ? "bg-white/15 font-semibold text-white" : "text-white/75 hover:text-white"
                )}
              >
                {dict[value]}
              </button>
            ))}
          </div>
        )}

        {reading && (
          topics.length > 0 ? (
            <ul
              tabIndex={0}
              aria-label={dict.read}
              className="mt-6 max-h-[30dvh] w-full overflow-y-auto border-y border-white/15 text-left"
            >
              {topics.map((topic) => (
                <li key={topic.id} className="border-b border-white/10 py-4 last:border-0">
                  <p className="font-heading text-xl font-bold leading-snug">{topic.title}</p>
                  {topic.body && <p className="mt-1.5 leading-relaxed text-white/80">{topic.body}</p>}
                </li>
              ))}
            </ul>
          ) : (
            <p className="mt-6 max-w-sm leading-relaxed text-white/80">{dict.noTopics}</p>
          )
        )}

        <div className="mt-auto flex flex-col items-center pt-8">
          {/* 읽기 모드에서는 시작 전까지 기도제목에 자리를 내준다 */}
          {(startedAt || !reading) && (
            <p role="timer" aria-label={dict.elapsed} className="mb-8 text-6xl font-light leading-none tabular-nums md:text-7xl">
              {formatTime(elapsed)}
            </p>
          )}

          <div className="flex flex-col items-center gap-3">
            {!startedAt && (
              <button type="button" className={goldButton} onClick={startPrayer}>
                {dict.start}
              </button>
            )}

            {isRunning && (
              <button type="button" className={lineButton} onClick={finishPrayer}>
                {dict.finish}
              </button>
            )}

            {/* 저장 (finished 후 표시) */}
            {finished && !saved && (
              <form action={formAction}>
                <input type="hidden" name="countryId" value={countryId} />
                <input type="hidden" name="mode" value={mode} />
                <input type="hidden" name="startedAt" value={startedAt?.toISOString() ?? ""} />
                <input type="hidden" name="endedAt" value={endedAt.toISOString()} />
                <input type="hidden" name="durationSeconds" value={elapsed} />
                <input type="hidden" name="clientId" value={clientId ?? ""} />
                <button type="submit" disabled={saving} className={goldButton}>
                  {saving ? dict.saving : failed ? dict.retry : dict.finishAndSave}
                </button>
              </form>
            )}

            <p role="status" className="flex items-center gap-2 rounded-full bg-background/70 px-4 py-1 text-white empty:hidden">
              {failed && dict.saveFailed}
              {saved && (
                <>
                  <Check aria-hidden="true" className="size-4 text-accent" />
                  {dict.saved}
                </>
              )}
            </p>

            {saved && (
              <Link href={`/${locale}/dashboard`} className={lineButton}>
                {dict.continue}
              </Link>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
