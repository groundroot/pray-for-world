// flag — SVG 국기. 이모지 국기는 Windows에서 "KR" 같은 글자로 표시된다.
import Image from "next/image";
import { cn } from "@/lib/utils";

/** 국기는 장식이다 — 옆에 항상 국가 이름이 있으므로 alt는 비운다. */
export function Flag({ code, className }: { code: string; className?: string }) {
  return (
    <Image
      src={`/flags/${code.toLowerCase()}.svg`}
      alt=""
      width={30}
      height={20}
      unoptimized
      loading="lazy"
      className={cn(
        "h-4 w-6 shrink-0 rounded-[2px] object-cover ring-1 ring-white/15",
        className
      )}
    />
  );
}
