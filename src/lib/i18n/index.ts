// 로케일 헬퍼 — 초기 로케일 감지 등 클라이언트에서 사용 가능한 순수 함수
import { DEFAULT_LOCALE, isLocale, LOCALES, type Locale } from "./config";

export function getDefaultLocale(): Locale {
  return DEFAULT_LOCALE;
}

export { isLocale, LOCALES };
export type { Locale };
