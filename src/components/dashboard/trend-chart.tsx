// trend-chart — 기도 트렌드 스파크라인 (최근 12주)
"use client";

export function TrendChart({
  data,
  label,
  accent = "#34d399",
}: {
  data: number[];
  label: string;
  accent?: string;
}) {
  if (data.length < 2) return null;
  const max = Math.max(...data);
  const min = Math.min(...data);
  const span = max - min || 1;

  // 넓은 라인 차트
  const points = data
    .map((v, i) => {
      const x = (i / (data.length - 1)) * 280;
      const y = 64 - ((v - min) / span) * 56;
      return `${x},${y}`;
    })
    .join(" ");

  // 면적 그라데이션
  const areaPoints = `0,72 ${points} 280,72`;

  return (
    <div className="panel p-4">
      <div className="flex items-center justify-between">
        <p className="text-xs uppercase tracking-wider text-white/50">{label}</p>
        <span className="text-xs font-semibold text-emerald-400">↑</span>
      </div>
      <svg viewBox="0 0 280 72" className="mt-2 h-16 w-full">
        <defs>
          <linearGradient id="trend-fill" x1="0" y1="0" x2="0" y2="1">
            <stop offset="0%" stopColor={accent} stopOpacity="0.3" />
            <stop offset="100%" stopColor={accent} stopOpacity="0" />
          </linearGradient>
        </defs>
        <polygon points={areaPoints} fill="url(#trend-fill)" />
        <polyline
          points={points}
          fill="none"
          stroke={accent}
          strokeWidth="2"
          strokeLinecap="round"
          strokeLinejoin="round"
        />
      </svg>
    </div>
  );
}
