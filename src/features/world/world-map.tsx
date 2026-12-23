// world-map — NASA 야간 위성 영상 위에 국가 윤곽을 겹친 세계 지도 (Equal Earth 도법)
//
// 자산 생성: scripts/build-maps.mjs, scripts/render-maps.py
// 지도는 보조 수단이다. 같은 나라를 목록에서 링크로 고를 수 있으므로
// 윤곽 196개를 탭 순서에 넣지 않고 보조 기술에는 그림 하나로 알린다.
import Image from "next/image";
import worldMap from "@/lib/geo/world-map.json";
import { cn } from "@/lib/utils";

const { width, height, shapes } = worldMap;

export function WorldMap({
  label,
  lit,
  litClassName = "fill-ice/20 stroke-ice/70",
  focus,
  onHover,
  onSelect,
  className,
}: {
  label: string;
  /** 밝게 표시할 국가 (ISO2) */
  lit: ReadonlySet<string>;
  litClassName?: string;
  /** 지금 가리키는 국가 */
  focus?: string | null;
  onHover?: (code: string | null) => void;
  onSelect?: (code: string) => void;
  className?: string;
}) {
  return (
    <div className={cn("relative", className)} style={{ aspectRatio: `${width} / ${height}` }}>
      <Image src="/maps/world.webp" alt="" fill unoptimized priority className="object-cover" />
      <svg
        viewBox={`0 0 ${width} ${height}`}
        role="img"
        aria-label={label}
        className="absolute inset-0 size-full"
        onPointerLeave={onHover && (() => onHover(null))}
      >
        {shapes.map((shape) => {
          const isLit = lit.has(shape.code);
          const isFocus = focus === shape.code;
          const props = {
            className: cn(
              "transition-[fill,stroke] duration-300",
              onSelect && "cursor-pointer",
              isFocus
                ? "fill-ice/55 stroke-white"
                : isLit
                  ? litClassName
                  : "fill-transparent stroke-ice/20"
            ),
            strokeWidth: isFocus ? 1.2 : 0.6,
            onPointerEnter: onHover && (() => onHover(shape.code)),
            onClick: onSelect && (() => onSelect(shape.code)),
          };
          return "d" in shape && shape.d ? (
            <path key={shape.code} d={shape.d} {...props} />
          ) : (
            <circle key={shape.code} cx={shape.x} cy={shape.y} r={isFocus ? 4 : 2.2} {...props} />
          );
        })}
      </svg>
    </div>
  );
}
