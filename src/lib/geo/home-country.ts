// 접속 국가를 알 수 없을 때 로케일로 대신하는 출발 국가
export const homeCountry = (locale: string) => (locale === "ko" ? "KR" : "US");
