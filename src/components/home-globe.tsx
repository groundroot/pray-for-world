// home-globe — 홈 첫 화면의 보기 전용 지구본. 내가 있는 나라에서 세계로 기도 wire가 뻗는다.
// 조작은 받지 않는다: 지구본 위에서도 페이지가 스크롤되어야 한다. 돌려 보기는 /world#globe.
"use client";

import { useSyncExternalStore } from "react";
import { GlobeExplorer } from "@/features/world/globe-explorer";

let webgl: boolean | undefined;
const hasWebGL = () => (webgl ??= !!document.createElement("canvas").getContext("webgl2"));
const subscribe = () => () => {};

export function HomeGlobe(props: React.ComponentProps<typeof GlobeExplorer>) {
  // WebGL이 없는 기기에서 홈 전체가 오류 화면이 되지 않게 지구본만 뺀다
  const supported = useSyncExternalStore(subscribe, hasWebGL, () => false);

  return (
    <div
      aria-hidden="true"
      inert
      className="pointer-events-none relative -mx-4 aspect-square w-[calc(100%+2rem)] max-w-[560px] shrink-0 [mask-image:radial-gradient(closest-side,#000_82%,transparent)] lg:mx-0 lg:w-full lg:max-w-[680px] lg:justify-self-end"
    >
      {supported && <GlobeExplorer {...props} ambient />}
    </div>
  );
}
