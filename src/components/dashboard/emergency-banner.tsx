// emergency-banner — 긴급 기도 배너 (대시보드 상단)
// 국기 + 국가명 + 긴급 배지 + type 아이콘. 클릭 시 해당 국가 상세로 이동.
"use client";

import Link from "next/link";
import { AlertTriangle, Flame, ShieldAlert, Siren, Waves } from "lucide-react";
import type { EmergencyEvent } from "@/lib/data-access/emergency/repository";

const TYPE_ICONS = {
  disaster: Waves,
  terrorism: Flame,
  war: Siren,
  persecution: ShieldAlert,
  other: AlertTriangle,
} as const;

const SEVERITY_COLORS = {
  critical: "border-red-500/60 bg-red-950/60",
  high: "border-orange-500/50 bg-orange-950/50",
  moderate: "border-amber-500/40 bg-amber-950/40",
} as const;

export function EmergencyBanner({
  events,
  locale,
  dict,
}: {
  events: EmergencyEvent[];
  locale: string;
  dict: {
    emergency: string;
    emergencyTypes: Record<string, string>;
  };
}) {
  if (events.length === 0) return null;

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pt-3">
      <div className="flex flex-col gap-2">
        {events.map((ev) => {
          const Icon = TYPE_ICONS[ev.type] ?? AlertTriangle;
          return (
            <Link
              key={ev.id}
              href={`/${locale}/world/${ev.country_code.toLowerCase()}`}
              className={`flex items-center gap-3 rounded-xl border px-4 py-3 backdrop-blur-lg transition-transform hover:scale-[1.01] ${SEVERITY_COLORS[ev.severity]}`}
            >
              <span className="text-2xl leading-none">{ev.emoji_flag ?? "🏳️"}</span>
              <div className="min-w-0 flex-1">
                <div className="flex items-center gap-2">
                  <span className="truncate font-semibold text-white">
                    {ev.country_name}
                  </span>
                  <span className="shrink-0 rounded-full bg-red-500 px-2 py-0.5 text-[10px] font-bold uppercase tracking-wider text-white">
                    {dict.emergency}
                  </span>
                  <span className="shrink-0 rounded-full bg-white/10 px-2 py-0.5 text-[10px] text-white/70">
                    {dict.emergencyTypes[ev.type] ?? ev.type}
                  </span>
                </div>
                <p className="mt-0.5 truncate text-sm text-white/80">{ev.title}</p>
              </div>
              <Icon className="h-5 w-5 shrink-0 text-red-300" />
            </Link>
          );
        })}
      </div>
    </div>
  );
}
