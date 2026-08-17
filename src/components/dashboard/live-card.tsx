// live-card — "지금 기도 중" 라이브 오버레이 카드
// 레퍼런스: Globe Dashboard "Parcels in the way" 오버레이 카드
"use client";

export function LiveCard({
  count,
  label,
  sub,
}: {
  count: number;
  label: string;
  sub: string;
}) {
  return (
    <div className="panel pointer-events-none absolute left-1/2 top-4 -translate-x-1/2 px-5 py-3">
      <div className="flex items-center gap-3.5">
        <span className="relative flex h-2.5 w-2.5">
          <span className="absolute inline-flex h-full w-full animate-ping rounded-full bg-emerald-400 opacity-60 motion-reduce:animate-none" />
          <span className="relative inline-flex h-2.5 w-2.5 rounded-full bg-emerald-400 shadow-[0_0_10px_2px_rgba(52,211,153,0.55)]" />
        </span>
        <div>
          <p className="text-sm font-semibold text-white">{label}</p>
          <p className="text-xs text-white/50">{sub}</p>
        </div>
        <span className="panel-value pl-1 text-2xl font-semibold text-white">{count}</span>
      </div>
    </div>
  );
}
