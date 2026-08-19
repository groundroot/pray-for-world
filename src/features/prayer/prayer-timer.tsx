// 기도 타이머 — 클라이언트 상태, 오프라인 동작 (MVP 오프라인 범위)
// Silent Prayer / Read Prayer 모드 토글 지원
"use client";

import { useCallback, useEffect, useRef, useState, useActionState } from "react";
import { useRouter } from "next/navigation";
import { Button } from "@/components/ui/button";
import { savePrayerSession } from "@/features/prayer/actions";
import { DURATION_MAX } from "@/features/prayer/schemas";
import type { PrayerMode } from "@/types/database";
import { isPrayerMode } from "@/types/database";

type PrayerTopic = {
  id: string;
  title: string;
  body: string | null;
};

type Dict = {
  prayFor: string;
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

function formatTime(seconds: number) {
  const h = Math.floor(seconds / 3600);
  const m = Math.floor((seconds % 3600) / 60);
  const s = seconds % 60;
  return [h, m, s].map((n) => String(n).padStart(2, "0")).join(":");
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
  const [isRunning, setIsRunning] = useState(false);
  const [startedAt, setStartedAt] = useState<Date | null>(null);
  const [endedAt, setEndedAt] = useState<Date | null>(null);
  const [finished, setFinished] = useState(false);
  const [clientId, setClientId] = useState<string | null>(null);
  const intervalRef = useRef<ReturnType<typeof setInterval> | null>(null);

  // 모드 전환 (기도 시작 전에만)
  const switchMode = (next: PrayerMode) => {
    if (!isRunning && !finished && isPrayerMode(next)) {
      setMode(next);
      router.replace(`/${locale}/pray/${countryCode.toLowerCase()}?mode=${next}`, {
        scroll: false,
      });
    }
  };

  // 기도 시작 시각 기록 + 타이머 시작
  const startPrayer = useCallback(() => {
    const now = new Date();
    setStartedAt(now);
    setIsRunning(true);
    setClientId(crypto.randomUUID());
    intervalRef.current = setInterval(() => {
      setElapsed((prev) => {
        if (prev >= DURATION_MAX) {
          if (intervalRef.current) clearInterval(intervalRef.current);
          return DURATION_MAX;
        }
        return prev + 1;
      });
    }, 1000);
  }, []);

  useEffect(() => {
    return () => {
      if (intervalRef.current) clearInterval(intervalRef.current);
    };
  }, []);

  const [saveState, formAction] = useActionState(savePrayerSession, {
    status: "idle",
  });

  // finish 시 상태 저장 (하단 form의 hidden input으로 전달)
  const finishPrayer = () => {
    if (intervalRef.current) clearInterval(intervalRef.current);
    setEndedAt(new Date());
    setIsRunning(false);
    setFinished(true);
  };

  const saved = saveState.status === "saved";
  const failed = saveState.status === "error";

  return (
    <div className="flex flex-1 flex-col items-center justify-center px-6 py-12 text-center">
      <p className="text-6xl">{countryCode}</p>
      <h1 className="mt-4 text-3xl font-semibold">
        {dict.prayFor} {countryName}
      </h1>

      {/* 모드 토글 (시작 전에만) */}
      {!isRunning && !finished && (
        <div className="mt-4 flex gap-2">
          <Button
            size="sm"
            variant={mode === "silent" ? "default" : "outline"}
            onClick={() => switchMode("silent")}
          >
            {dict.silent}
          </Button>
          <Button
            size="sm"
            variant={mode === "read" ? "default" : "outline"}
            onClick={() => switchMode("read")}
          >
            {dict.read}
          </Button>
        </div>
      )}

      {/* Read 모드 — 기도제목 표시 */}
      {mode === "read" && topics.length > 0 && (
        <div className="mt-6 max-h-64 w-full max-w-md overflow-y-auto rounded-lg border bg-card p-4 text-left">
          <ul className="flex flex-col gap-3">
            {topics.map((topic, i) => (
              <li key={topic.id}>
                <p className="text-sm font-medium">
                  {String(i + 1).padStart(2, "0")} {topic.title}
                </p>
                {topic.body && (
                  <p className="mt-0.5 text-xs text-muted-foreground">
                    {topic.body}
                  </p>
                )}
              </li>
            ))}
          </ul>
        </div>
      )}

      {/* 타이머 */}
      <div className="my-10 font-mono text-6xl font-semibold tabular-nums">
        {formatTime(elapsed)}
      </div>
      <p className="text-xs text-muted-foreground">{dict.elapsed}</p>

      {!isRunning && !finished && (
        <Button size="lg" className="mt-8 h-14 px-10 text-base" onClick={startPrayer}>
          {dict.start}
        </Button>
      )}

      {isRunning && (
        <Button
          size="lg"
          variant="secondary"
          className="mt-8 h-14 px-10 text-base"
          onClick={finishPrayer}
        >
          {dict.finish}
        </Button>
      )}

      {/* 저장 (finished 후 표시) */}
      {finished && (
        <form action={formAction} className="mt-8 flex flex-col items-center gap-3">
          <input type="hidden" name="countryId" value={countryId} />
          <input type="hidden" name="mode" value={mode} />
          <input
            type="hidden"
            name="startedAt"
            value={startedAt?.toISOString() ?? ""}
          />
          <input
            type="hidden"
            name="endedAt"
            value={endedAt?.toISOString() ?? ""}
          />
          <input type="hidden" name="durationSeconds" value={elapsed} />
          <input type="hidden" name="clientId" value={clientId ?? ""} />

          {saveState.status !== "saved" && (
            <Button
              type="submit"
            >
              {saveState.status === "idle"
                ? dict.finishAndSave
                : saveState.status === "error"
                  ? dict.retry
                  : dict.saving}
            </Button>
          )}

          {failed && (
            <p className="text-sm text-destructive">{dict.saveFailed}</p>
          )}
          {saved && (
            <>
              <p className="text-sm text-emerald-600">{dict.saved}</p>
              <Button
                type="button"
                variant="outline"
                onClick={() => router.push(`/${locale}/dashboard`)}
              >
                {dict.continue}
              </Button>
            </>
          )}
        </form>
      )}
    </div>
  );
}
