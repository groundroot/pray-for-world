// Service Worker — Pray for World
// 원칙: 공개 콘텐츠만 캐시. 개인 데이터(세션 목록 등)는 절대 캐시하지 않음 (SECURITY.md §13)
// MVP: 앱 셸(정적 자산) 프리캐시 + stale-while-revalidate. 타이머 화면은 로케일별 프리캐시.

const CACHE_NAME = "pfw-v2";

// 캐시는 denylist가 아니라 allowlist로 제한한다. 새 인증 경로가 추가되어도
// 명시적으로 허용하기 전에는 응답이 기기에 남지 않아야 한다.
const CACHEABLE_NAVIGATION_PATH = /^\/(?:$|(?:ko|en)(?:$|\/world(?:\/[a-z]{2})?|\/pray\/[a-z]{2}))\/?$/i;
const CACHEABLE_ASSET_DESTINATIONS = new Set([
  "font",
  "image",
  "manifest",
  "script",
  "style",
]);

// MVP 프리캐시 대상: 정적 자산 + 공개 페이지 (오프라인 기도 지원)
// /pray/[code]는 동적 경로라 프리캐시 불가 — 네비게이션 폴백(/ko/world 캐시)으로 처리
const PRECACHE_URLS = [
  "/",
  "/ko/world",
  "/en/world",
  "/icons/icon-192.png",
  "/icons/icon-512.png",
];

self.addEventListener("install", (event) => {
  event.waitUntil(
    caches
      .open(CACHE_NAME)
      .then((cache) => cache.addAll(PRECACHE_URLS))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches
      .keys()
      .then((keys) =>
        Promise.all(
          keys
            .filter((key) => key !== CACHE_NAME)
            .map((key) => caches.delete(key))
        )
      )
      .then(() => self.clients.claim())
  );
});

// 네비게이션 요청: 네트워크 우선, 실패 시 캐시 폴백 (오프라인)
self.addEventListener("fetch", (event) => {
  const { request } = event;

  // POST 등 비-GET 요청은 캐시하지 않음 (기도 세션 저장 등)
  if (request.method !== "GET") return;

  const url = new URL(request.url);

  // 교차 출처와 API 응답은 캐시하지 않음
  if (url.origin !== self.location.origin || url.pathname.startsWith("/api/")) return;

  // navigation: network-first, offline fallback to cache
  if (request.mode === "navigate") {
    // 공개 콘텐츠와, PII를 렌더링하지 않는 기도 타이머 화면만 허용한다.
    // login/auth/admin/dashboard 등 인증·개인 응답은 브라우저의 기본 네트워크 처리에 맡긴다.
    if (!CACHEABLE_NAVIGATION_PATH.test(url.pathname)) return;

    const localeMatch = url.pathname.match(/^\/(ko|en)(?:\/|$)/);
    const offlineFallback = localeMatch ? `/${localeMatch[1]}/world` : "/ko/world";

    event.respondWith(
      fetch(request)
        .then((response) => {
          // 인증 리다이렉트(예: /pray → /login)는 원래 URL 아래에 캐시하지 않는다.
          if (response.ok && !response.redirected) {
            const copy = response.clone();
            caches.open(CACHE_NAME).then((cache) => cache.put(request, copy));
          }
          return response;
        })
        .catch(() =>
          caches.match(request).then((cached) => cached || caches.match(offlineFallback))
        )
    );
    return;
  }

  // Next.js RSC 요청(destination="") 등 데이터 응답은 제외하고 정적 자산만 캐시한다.
  if (!CACHEABLE_ASSET_DESTINATIONS.has(request.destination)) return;

  event.respondWith(
    caches.match(request).then((cached) => {
      const fetchPromise = fetch(request)
        .then((response) => {
          if (response && response.ok) {
            const copy = response.clone();
            caches.open(CACHE_NAME).then((cache) => cache.put(request, copy));
          }
          return response;
        })
        .catch(() => cached);
      return cached || fetchPromise;
    })
  );
});
