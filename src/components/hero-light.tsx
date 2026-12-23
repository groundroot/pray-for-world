// hero-light — 밤하늘에서 땅으로 내리는 빛 (Lightfall)
"use client";

import dynamic from "next/dynamic";
import { useSyncExternalStore } from "react";

const Lightfall = dynamic(() => import("@/components/Lightfall"), { ssr: false });

// 배열을 렌더마다 새로 만들면 WebGL 컨텍스트가 통째로 다시 생성된다
const COLORS = ["#E8B65A", "#8CC8FF", "#D8ECFF", "#5E86B5"];

const QUERY = "(prefers-reduced-motion: reduce)";
const subscribe = (onChange: () => void) => {
  const media = window.matchMedia(QUERY);
  media.addEventListener("change", onChange);
  return () => media.removeEventListener("change", onChange);
};

export function HeroLight() {
  const still = useSyncExternalStore(
    subscribe,
    () => window.matchMedia(QUERY).matches,
    () => true
  );
  if (still) return null;
  return (
    <div
      aria-hidden="true"
      className="rise absolute inset-0 opacity-80 [mask-image:linear-gradient(#000_30%,transparent_74%)]"
    >
      <Lightfall
        className=""
        dpr={Math.min(1.5, window.devicePixelRatio)}
        mixBlendMode={undefined}
        colors={COLORS}
        backgroundColor="#06121E"
        speed={0.28}
        streakCount={4}
        streakWidth={0.8}
        streakLength={1.7}
        glow={0.85}
        density={0.45}
        twinkle={0.7}
        zoom={2.4}
        backgroundGlow={0.35}
        opacity={0.76}
        mouseStrength={0.3}
      />
    </div>
  );
}
