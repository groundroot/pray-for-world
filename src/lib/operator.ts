// 스토어와 법적 고지에 공개하는 운영자 정보. 공개 저장소에 개인정보를 남기지 않도록 환경 변수로 받는다.
export const OPERATOR = {
  name: process.env.NEXT_PUBLIC_OPERATOR_NAME || null,
  email: process.env.NEXT_PUBLIC_SUPPORT_EMAIL || null,
  effectiveDate: process.env.NEXT_PUBLIC_LEGAL_EFFECTIVE_DATE || null,
};
