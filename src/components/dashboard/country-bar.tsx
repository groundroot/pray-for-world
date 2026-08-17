// country-bar — 국가별 기도 비중 바 차트 (상위 5개국)
// 레퍼런스: Globe Dashboard 카테고리 바 차트
"use client";

const BAR_COLORS = ["#4db8ff", "#34d399", "#a78bfa", "#fbbf24", "#f472b6"];

export function CountryBar({
  data,
  title,
}: {
  data: { code: string; count: number }[];
  title: string;
}) {
  if (data.length === 0) return null;
  const max = Math.max(...data.map((d) => d.count));

  return (
    <div className="panel p-4">
      <p className="text-xs uppercase tracking-wider text-white/50">{title}</p>

      {/* 바 차트 */}
      <div className="mt-3 flex h-24 items-end justify-around gap-2">
        {data.map((d, i) => (
          <div key={d.code} className="flex flex-col items-center gap-1">
            <span className="text-xs font-semibold text-white">{d.count}</span>
            <div
              className="w-8 rounded-t-md"
              style={{
                height: `${Math.max((d.count / max) * 72, 8)}px`,
                backgroundColor: BAR_COLORS[i % BAR_COLORS.length],
              }}
            />
            <span className="text-[10px] text-white/40">{d.code}</span>
          </div>
        ))}
      </div>
    </div>
  );
}
