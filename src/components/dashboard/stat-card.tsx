// stat-card — 대시보드 통계 카드 (라벨 · 큰 값 · 스파크라인 · 델타)
// 레퍼런스: Globe Dashboard Total/Status 카드
"use client";

export function StatCard({
  label,
  value,
  sub,
  delta,
  deltaPositive = true,
  spark,
  accent = "#4db8ff",
}: {
  label: string;
  value: string;
  sub?: string;
  delta?: string;
  deltaPositive?: boolean;
  spark?: number[];
  accent?: string;
}) {
  return (
    <div className="panel p-4">
      <div className="flex items-center justify-between">
        <p className="panel-label">{label}</p>
        {delta && (
          <span
            className={`rounded-full px-2 py-0.5 text-xs font-semibold ${
              deltaPositive ? "bg-emerald-500/20 text-emerald-400" : "bg-red-500/20 text-red-400"
            }`}
          >
            {delta}
          </span>
        )}
      </div>

      <p className="panel-value mt-2 text-[2rem] font-semibold leading-none text-white">
        {value}
      </p>

      <div className="mt-3 flex items-end justify-between gap-3">
        {sub && <p className="text-xs text-white/40">{sub}</p>}
        {spark && spark.length > 1 && <Spark data={spark} accent={accent} />}
      </div>
    </div>
  );
}

/**
 * 스파크라인 — 선 + 아래 그라디언트 면 + 끝점 강조.
 * 끝점의 발광 점은 지구본 위를 흐르는 기도 dot과 같은 시각 언어다.
 */
function Spark({ data, accent }: { data: number[]; accent: string }) {
  const W = 64;
  const H = 24;
  const max = Math.max(...data);
  const min = Math.min(...data);
  const pts = data.map((v, i) => {
    const x = (i / (data.length - 1)) * (W - 4) + 2;
    const y = H - 3 - ((v - min) / (max - min || 1)) * (H - 8);
    return [x, y] as const;
  });
  const line = pts.map(([x, y]) => `${x},${y}`).join(" ");
  const [lastX, lastY] = pts[pts.length - 1];
  // 고유 id — 같은 페이지에 카드가 여러 개 있어도 그라디언트가 섞이지 않게
  const id = `spark-${accent.replace("#", "")}`;

  return (
    <svg viewBox={`0 0 ${W} ${H}`} className="h-6 w-16 overflow-visible" aria-hidden>
      <defs>
        <linearGradient id={id} x1="0" y1="0" x2="0" y2="1">
          <stop offset="0%" stopColor={accent} stopOpacity="0.34" />
          <stop offset="100%" stopColor={accent} stopOpacity="0" />
        </linearGradient>
      </defs>
      <polygon fill={`url(#${id})`} points={`2,${H} ${line} ${W - 2},${H}`} />
      <polyline
        fill="none"
        stroke={accent}
        strokeWidth="1.5"
        strokeLinecap="round"
        strokeLinejoin="round"
        points={line}
      />
      <circle cx={lastX} cy={lastY} r="3.2" fill={accent} opacity="0.28" />
      <circle cx={lastX} cy={lastY} r="1.6" fill={accent} />
    </svg>
  );
}
