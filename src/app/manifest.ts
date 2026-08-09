// PWA manifest (Next.js 16 네이티브 지원)
import type { MetadataRoute } from "next";

export default function manifest(): MetadataRoute.Manifest {
  return {
    name: "Pray for World",
    short_name: "Pray",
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
    ],
  };
}
