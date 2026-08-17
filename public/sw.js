// Service Worker — Pray for World
// 원칙: 공개 콘텐츠만 캐시. 개인 데이터(세션 목록 등)는 절대 캐시하지 않음 (SECURITY.md §13)
// MVP: 앱 셸(정적 자산) 프리캐시 + stale-while-revalidate. 타이머 화면은 로케일별 프리캐시.

const CACHE_NAME = "pfw-v1";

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

  // API 요청은 캐시하지 않음
  if (request.url.includes("/api/")) return;

  // 개인 데이터 경로(dashboard)는 캐시하지 않음
  if (request.url.includes("/dashboard")) return;

  const url = new URL(request.url);

  // navigation: network-first, offline fallback to cache
  if (request.mode === "navigate") {
    event.respondWith(
      fetch(request)
        .then((response) => {
          const copy = response.clone();
          caches.open(CACHE_NAME).then((cache) => cache.put(request, copy));
          return response;
        })
        .catch(() =>
          caches.match(request).then((cached) => cached || caches.match("/ko/world"))
        )
    );
    return;
  }

  // 정적 자산·이미지: stale-while-revalidate
  if (url.origin === self.location.origin) {
    event.respondWith(
      caches.match(request).then((cached) => {
        const fetchPromise = fetch(request)
          .then((response) => {
            if (response && response.status === 200) {
              const copy = response.clone();
              caches.open(CACHE_NAME).then((cache) => cache.put(request, copy));
            }
            return response;
          })
          .catch(() => cached);
        return cached || fetchPromise;
      })
    );
  }
});
