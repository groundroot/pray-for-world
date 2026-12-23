// DB의 정치체제 값은 영어 원문이다 (country_details.government_type)
const KO: Record<string, string> = {
  republic: "공화국",
  "constitutional republic": "입헌 공화국",
  "federal republic": "연방 공화국",
  "parliamentary republic": "의원내각제 공화국",
  "people's republic": "인민공화국",
  federation: "연방",
  "unitary state": "단일 국가",
  "parliamentary system": "의원내각제",
  "presidential system": "대통령제",
  "semi-presidential system": "이원집정부제",
  "Westminster system": "웨스트민스터식 의원내각제",
  "provisional government": "과도정부",
};

/** 번역이 없는 값은 원문을 그대로 보여 준다. */
export function governmentLabel(value: string, locale: string): string {
  if (locale === "ko") return KO[value] ?? value;
  return value.charAt(0).toUpperCase() + value.slice(1);
}
