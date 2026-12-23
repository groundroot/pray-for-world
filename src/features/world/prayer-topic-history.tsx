// prayer-topic-history — 이전 기도제목 히스토리 (클라이언트 토글)
"use client";

import { useState } from "react";
import { ChevronRight } from "lucide-react";
import type { PrayerTopicHistory } from "@/lib/data-access/prayer-topics/repository";

export function PrayerTopicHistory({
  history,
  dict,
}: {
  history: PrayerTopicHistory[];
  dict: {
    prayerTopicHistory: string;
    validPeriod: string;
    noData: string;
  };
}) {
  const [open, setOpen] = useState(false);

  if (history.length === 0) return null;

  return (
    <section className="mt-6">
      <button
        type="button"
        aria-expanded={open}
        onClick={() => setOpen((v) => !v)}
        className="flex items-center gap-2 text-sm font-medium text-white/70 transition-colors hover:text-white"
      >
        <ChevronRight className={`size-4 transition-transform ${open ? "rotate-90" : ""}`} />
        {dict.prayerTopicHistory}
        <span className="text-xs text-white/60">({history.length})</span>
      </button>

      {open && (
        <ul className="mt-3 flex flex-col gap-3">
          {history.map((topic) => (
            <li key={topic.id} className="border-t border-white/10 pt-3">
              <div className="flex items-center justify-between">
                <h3 className="font-medium text-white/80">{topic.title}</h3>
                {topic.valid_from && topic.valid_until && (
                  <span className="shrink-0 text-xs text-white/60">
                    {dict.validPeriod}: {topic.valid_from} ~ {topic.valid_until}
                  </span>
                )}
              </div>
              {topic.body && (
                <p className="mt-1 text-sm text-muted-foreground">{topic.body}</p>
              )}
            </li>
          ))}
        </ul>
      )}
    </section>
  );
}
