// horizon — 궤도에서 본 지구 지평선. 같은 구도의 밤·새벽 두 장을 겹친다.
// 이미지 생성: scripts/render-horizon.py (NASA Black Marble 2016)
import Image from "next/image";
import { cn } from "@/lib/utils";

export function Horizon({
  dawn = 0,
  dawnClassName,
  priority = false,
  className,
}: {
  /** 0 = 한밤, 1 = 해가 지평선에 걸린 새벽 */
  dawn?: number;
  dawnClassName?: string;
  priority?: boolean;
  className?: string;
}) {
  const image = "object-cover object-top";
  return (
    <div
      aria-hidden="true"
      className={cn("pointer-events-none absolute inset-x-0 bottom-0", className)}
    >
      <Image src="/images/horizon-night.webp" alt="" fill sizes="(max-width: 768px) 1100px, 100vw" priority={priority} className={image} />
      {(dawn > 0 || dawnClassName) && (
        <Image
          src="/images/horizon-dawn.webp"
          alt=""
          fill
          sizes="(max-width: 768px) 1100px, 100vw"
          className={cn(image, "transition-opacity duration-1000 ease-linear", dawnClassName)}
          style={dawnClassName ? undefined : { opacity: dawn }}
        />
      )}
    </div>
  );
}
