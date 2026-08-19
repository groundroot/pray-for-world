# Closed Beta Checklist

Pray for World MVP 0.1의 100~300명 규모 Closed Beta 운영 체크리스트다.

## 시작 전

- [ ] Google 또는 Apple OAuth Provider를 Supabase에서 활성화하고 실제 로그인 성공 확인
- [x] Production 배포 확인: `https://pray-for-world-eight.vercel.app`
- [x] Production Supabase 환경변수 등록 확인
- [ ] Supabase Auth URL Configuration에 Production callback 등록
- [ ] 테스트 계정으로 로그인 → 국가 선택 → 기도 → 세션 저장 → 대시보드 집계 확인
- [ ] 이메일 매직 링크 수신·콜백·로그아웃 확인
- [ ] 모바일 Safari/Chrome에서 PWA 설치 및 타이머 오프라인 동작 확인
- [ ] SECURITY.md 출시 체크리스트 최종 승인

## 참가자 피드백

- [ ] 국가를 찾고 기도제목을 시작하는 데 걸린 시간
- [ ] 기도 타이머와 완료·재시도 흐름의 이해도
- [ ] 로그인·매직 링크 불편 사항
- [ ] 한국어/영어 번역 오류 및 출처 신뢰성
- [ ] 모바일 화면 오류·접근성 문제
- [ ] 개인정보·민감 국가 정보 노출 우려

## 운영 원칙

- 참가자에게 공개 기도문이나 선교사 개인정보를 요청하지 않는다.
- 국가별 피드백은 개인 식별 정보와 분리해 기록한다.
- 버그 재현 시 브라우저, OS, locale, route, 발생 시각만 수집한다.
- 중대한 인증·개인정보 문제는 즉시 베타를 중지하고 로그를 보존한다.

## 종료 기준

- [ ] 치명적 인증/세션 저장 오류 0건
- [ ] 개인정보·RLS 이슈 0건
- [ ] 번역·출처 오류 수정 목록 완료
- [ ] 참가자 피드백과 수정 내역을 릴리스 노트에 반영
