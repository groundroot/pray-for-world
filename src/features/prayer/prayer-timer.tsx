// 기도 타이머 — 클라이언트 상태, 오프라인 동작 (MVP 오프라인 범위)
"use client";

import { useCallback, useEffect, useRef, useState, useActionState } from "react";
import { useRouter } from "next/navigation";
import { Button } from "@/components/ui/button";
import { savePrayerSession } from "@/features/prayer/actions";
import { DURATION_MAX } from "@/features/prayer/schemas";
import type { PrayerMode } from "@/types/database";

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
  mode,
  dict,
}: {
  locale: string;
  countryCode: string;
  countryName: string;
  countryId: string;
  mode: PrayerMode;
  dict: Dict;
}) {
  const router = useRouter();
  const [elapsed, setElapsed] = useState(0);
  const [isRunning, setIsRunning] = useState(false);
  const [startedAt, setStartedAt] = useState<Date | null>(null);
  const [finished, setFinished] = useState(false);
  const [clientId, setClientId] = useState<string | null>(null);
  const intervalRef = useRef<ReturnType<typeof setInterval> | null>(null);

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
      <p className="mt-2 text-sm text-muted-foreground">
        {mode === "silent" ? dict.silent : dict.read}
      </p>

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
            value={new Date().toISOString()}
          />
          <input type="hidden" name="durationSeconds" value={elapsed} />
          <input type="hidden" name="clientId" value={clientId ?? ""} />

          {saveState.status !== "saved" && (
            <Button
              type="submit"
              disabled={saveState.status === "error"}
            >
              {saveState.status === "idle"
                ? dict.finishAndSave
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
