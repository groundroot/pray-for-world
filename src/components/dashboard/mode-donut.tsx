// mode-donut — 기도 모드 비율 도넛 차트 (Silent/Read)
// 레퍼런스: Globe Dashboard 원형 비율 차트
"use client";

export function ModeDonut({
  silent,
  read,
  labels,
}: {
  silent: number;
  read: number;
  labels: { silent: string; read: string };
}) {
  const total = silent + read;
  if (total === 0) return null;
  const silentPct = Math.round((silent / total) * 100);
  const readPct = 100 - silentPct;

  // 도넛: stroke-dasharray로 두 섹션 렌더
  const radius = 40;
  const circumference = 2 * Math.PI * radius;

  return (
    <div className="panel flex items-center gap-4 p-4">
      <div className="relative h-24 w-24">
        <svg viewBox="0 0 100 100" className="h-full w-full -rotate-90">
          {/* Silent 섹션 */}
          <circle
            cx="50" cy="50" r={radius} fill="none"
            stroke="#E8B65A" strokeWidth="10" strokeLinecap="butt"
            strokeDasharray={`${(silentPct / 100) * circumference} ${circumference}`}
          />
          {/* Read 섹션 */}
          <circle
            cx="50" cy="50" r={radius} fill="none"
            stroke="#4db8ff" strokeWidth="10" strokeLinecap="butt"
            strokeDasharray={`${(readPct / 100) * circumference} ${circumference}`}
            strokeDashoffset={-((silentPct / 100) * circumference)}
          />
        </svg>
        <div className="absolute inset-0 flex flex-col items-center justify-center">
          <span className="text-sm font-semibold text-white">{total}</span>
          <span className="text-[10px] text-white/40">total</span>
        </div>
      </div>

      <div className="flex min-w-0 flex-1 flex-col gap-2 text-sm">
        <div className="flex items-center gap-2">
          <span className="h-2.5 w-2.5 shrink-0 rounded-full bg-[#E8B65A]" />
          <span className="whitespace-nowrap text-[13px] text-white/70">{labels.silent}</span>
          <span className="panel-value ml-auto shrink-0 font-semibold text-white">
            {silentPct}%
          </span>
        </div>
        <div className="flex items-center gap-2">
          <span className="h-2.5 w-2.5 shrink-0 rounded-full bg-[#4db8ff]" />
          <span className="whitespace-nowrap text-[13px] text-white/70">{labels.read}</span>
          <span className="panel-value ml-auto shrink-0 font-semibold text-white">
            {readPct}%
          </span>
        </div>
      </div>
    </div>
  );
}
