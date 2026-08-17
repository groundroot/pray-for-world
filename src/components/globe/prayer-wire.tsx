// prayer-wire — 실시간 기도 피드 (익명 이벤트, SECURITY.md §7)
// Supabase Realtime 구독: prayer_events INSERT → wire에 즉시 표시
"use client";

import { useEffect, useRef, useState } from "react";
import { createClient } from "@/lib/supabase/client";
import type { PrayerEvent } from "@/lib/data-access/prayer-events/repository";

type WireDict = {
  prayingNow: string;
  wireLatest: string;
  wireEmpty: string;
  silent: string;
  read: string;
};

const MAX_EVENTS = 12;

export function PrayerWire({
  dict,
  className,
}: {
  dict: WireDict;
  className?: string;
}) {
  const [events, setEvents] = useState<PrayerEvent[]>([]);
  const [liveCount, setLiveCount] = useState(0);
  const [connected, setConnected] = useState(false);
  const mounted = useRef(true);

  useEffect(() => {
    mounted.current = true;
    const supabase = createClient();

    // 초기 로드 — 최근 이벤트
    supabase
      .from("prayer_events")
      .select("id, country_code, mode, duration_seconds, created_at")
      .order("created_at", { ascending: false })
      .limit(MAX_EVENTS)
      .then(({ data }) => {
        if (mounted.current) setEvents((data ?? []) as unknown as PrayerEvent[]);
      });

    // Realtime 구독 — INSERT만 (익명 이벤트 테이블만, 원본 세션 아님)
    const channel = supabase
      .channel("prayer-wire")
      .on(
        "postgres_changes",
        { event: "INSERT", schema: "public", table: "prayer_events" },
        (payload) => {
          if (!mounted.current) return;
          const ev = payload.new as PrayerEvent;
          setEvents((prev) => [ev, ...prev].slice(0, MAX_EVENTS));
          setLiveCount((n) => n + 1);
        }
      )
      .subscribe((status) => {
        if (mounted.current && status === "SUBSCRIBED") setConnected(true);
      });

    return () => {
      mounted.current = false;
      supabase.removeChannel(channel);
    };
  }, []);

  return (
    <div className={className}>
      <div className="mx-auto max-w-3xl rounded-2xl border border-white/10 bg-black/25 p-4 shadow-[0_8px_40px_rgba(0,0,0,0.4)] backdrop-blur-xl">
        {/* 라이브 카운터 */}
        <div className="flex items-center justify-center gap-2">
          <span
            className={`h-2 w-2 rounded-full ${connected ? "animate-pulse bg-emerald-400" : "bg-slate-500"}`}
          />
          <p className="text-sm font-medium text-white/90">
            {connected
              ? dict.prayingNow.replace("{count}", String(liveCount || events.length))
              : dict.wireLatest}
          </p>
        </div>

        {/* 최근 기도 티커 */}
        {events.length === 0 ? (
          <p className="mt-2 text-center text-xs text-white/60">
            {dict.wireEmpty}
          </p>
        ) : (
          <div className="mt-2 overflow-hidden">
            <div className="flex animate-[wire-scroll_30s_linear_infinite] gap-3 whitespace-nowrap">
              {[...events, ...events].map((ev, i) => (
                <span
                  key={`${ev.id}-${i}`}
                  className="inline-flex items-center gap-1.5 rounded-full border border-white/10 bg-white/5 px-3 py-1 text-xs text-white/90"
                >
                  <span className="text-sm leading-none">{flagEmoji(ev.country_code)}</span>
                  <span className="font-medium">{ev.country_code}</span>
                  <span className="text-white/50">·</span>
                  <span>{ev.mode === "read" ? dict.read : dict.silent}</span>
                  {ev.duration_seconds ? (
                    <>
                      <span className="text-white/50">·</span>
                      <span className="tabular-nums">{Math.round(ev.duration_seconds / 60)}m</span>
                    </>
                  ) : null}
                </span>
              ))}
            </div>
          </div>
        )}
      </div>
    </div>
  );
}

/** ISO 3166-1 alpha-2 → 국기 이모지 */
function flagEmoji(code: string): string {
  const base = 0x1f1e6;
  const chars = code.toUpperCase();
  return String.fromCodePoint(
    ...chars.split("").map((c) => base + c.charCodeAt(0) - 65)
  );
}
