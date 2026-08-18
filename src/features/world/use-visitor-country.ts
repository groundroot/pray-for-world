"use client";

// 방문자 국가 추정 — 지구본 초기 시점을 그 나라에 맞추는 데만 쓴다.
//
// 1순위: 플랫폼이 붙여 준 국가 헤더 (/api/geo)
// 2순위: 브라우저 언어의 지역 서브태그 (ko-KR → KR)
//
// 어느 쪽도 개인 위치가 아니다. 저장하지도 않는다 (SECURITY.md §1.3).
import { useEffect, useState } from "react";

/** navigator.language의 지역 서브태그. "ko-KR" → "KR", "ko" → null */
function regionFromLanguage(): string | null {
  if (typeof navigator === "undefined") return null;
  for (const tag of navigator.languages ?? [navigator.language]) {
    try {
      const region = new Intl.Locale(tag).region;
      if (region && /^[A-Z]{2}$/.test(region)) return region;
    } catch {
      // 형식이 이상한 태그는 건너뛴다
    }
  }
  return null;
}

export function useVisitorCountry(): string | null {
  const [code, setCode] = useState<string | null>(null);

  useEffect(() => {
    let cancelled = false;
    // 헤더 조회는 실패해도 조용히 넘어간다 — 없으면 언어로 대체한다
    fetch("/api/geo")
      .then((r) => (r.ok ? r.json() : null))
      .then((d: { country?: string | null } | null) => {
        if (cancelled) return;
        setCode(d?.country ?? regionFromLanguage());
      })
      .catch(() => {
        if (!cancelled) setCode(regionFromLanguage());
      });
    return () => {
      cancelled = true;
    };
  }, []);

  return code;
}
