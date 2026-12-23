// PWA manifest (Next.js 16 네이티브 지원)
import type { MetadataRoute } from "next";

export default function manifest(): MetadataRoute.Manifest {
  return {
    id: "/",
    name: "Pray for World",
    short_name: "Pray for World",
    description:
      "Every Nation. Every Language. Every Day. Pray for World.",
    start_url: "/ko/world",
    scope: "/",
    display: "standalone",
    background_color: "#06121E",
    theme_color: "#06121E",
    lang: "ko",
    icons: [
      {
        src: "/icons/icon-192.png",
        sizes: "192x192",
        type: "image/png",
      },
      {
        src: "/icons/icon-512.png",
        sizes: "512x512",
        type: "image/png",
      },
      {
        // 십자가와 지평선이 안전 영역 안에 있어 같은 그림을 Android 아이콘 모양으로 잘라 쓴다
        src: "/icons/icon-512.png",
        sizes: "512x512",
        type: "image/png",
        purpose: "maskable",
      },
    ],
  };
}
