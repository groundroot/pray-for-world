// country-map — NASA 야간 위성 영상 위의 국가 지도 (서버 컴포넌트)
// 정적 자산만 쓴다 — 외부 지도 타일·요청 없음 (PWA 오프라인, SECURITY.md §13)
// 좌표는 국가 경계와 수도 — 개인 위치 아님 (SECURITY.md §1.3)
// 자산 생성: scripts/build-maps.mjs, scripts/render-maps.py
import Image from "next/image";
import capitals from "@/lib/geo/capitals.json";
import { cn } from "@/lib/utils";

export function CountryMap({
  code,
  label,
  capital,
  className,
}: {
  code: string;
  label: string;
  capital: string | null;
  className?: string;
}) {
  const at = (capitals as unknown as Record<string, [number, number] | undefined>)[code];
  const src = `/maps/${code.toLowerCase()}`;
  return (
    <div role="img" aria-label={label} className={cn("aspect-[1400/880]", className)}>
      <div className="map-fade absolute inset-0">
        <Image src={`${src}.webp`} alt="" fill unoptimized priority />
        <Image src={`${src}.svg`} alt="" fill unoptimized priority />
      </div>
      {at && capital && (
        <span
          className="absolute flex -translate-y-1/2 items-center gap-2 text-xs font-medium text-white"
          style={{ left: `calc(${at[0]}% - 4px)`, top: `${at[1]}%` }}
        >
          <span className="size-2 rounded-full border border-background bg-white" />
          <span className="rounded-sm bg-background/75 px-1.5 py-0.5">{capital}</span>
        </span>
      )}
    </div>
  );
}
