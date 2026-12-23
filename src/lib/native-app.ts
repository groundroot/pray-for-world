// iOS 앱(mobile/) 안에서 열렸는지 확인하고, 앱이 넣어 준 플러그인을 쓴다.
// 플러그인은 앱이 window.Capacitor로 주입하므로 웹 번들에는 의존성이 없다.
"use client";

import { useSyncExternalStore } from "react";

type Capacitor = {
  isNativePlatform(): boolean;
  Plugins: {
    Browser: { open(options: { url: string }): Promise<void>; close(): Promise<void> };
    App: {
      addListener(
        event: "appUrlOpen",
        callback: (data: { url: string }) => void
      ): Promise<{ remove(): Promise<void> }> | { remove(): Promise<void> };
    };
  };
};

export function nativeApp(): Capacitor | null {
  const capacitor = (window as unknown as { Capacitor?: Capacitor }).Capacitor;
  return capacitor?.isNativePlatform() ? capacitor : null;
}

const subscribe = () => () => {};
export function useIsNativeApp(): boolean {
  return useSyncExternalStore(subscribe, () => nativeApp() !== null, () => false);
}
