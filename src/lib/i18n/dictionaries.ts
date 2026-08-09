// UI 문자열 사전 (로케일별 JSON). 서버 컴포넌트에서만 사용.
export const dictionaries = {
  ko: () => import("@/messages/ko.json").then((m) => m.default),
  en: () => import("@/messages/en.json").then((m) => m.default),
} as const;

export type Locale = keyof typeof dictionaries;

export async function getDictionary(locale: Locale) {
  return dictionaries[locale]();
}
