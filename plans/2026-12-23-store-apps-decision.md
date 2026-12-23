# 결정: 스토어 앱 방식 (2026-12-23)

`ARCHITECTURE.md`는 모바일 앱을 PWA 검증 뒤에 정하기로 했다. 2027년 1월 스토어 출시가 정해져 아래처럼 정한다.

- **iPhone**: Capacitor 앱이 배포된 웹사이트를 연다. iOS 웹뷰에서는 Google 로그인이 막히므로 로그인만 시스템 브라우저에서 하고 `prayforworld://auth-callback`으로 돌아온다.
- **Android**: Trusted Web Activity(Bubblewrap). Chrome이 그대로 실행되어 별도 로그인 처리가 필요 없다.
- **화면을 새로 만들지 않는 이유**: 웹 하나로 세 곳을 유지할 수 있고, 1월 일정 안에 가능하다.
- **대가**: App Store 심사 4.2(최소 기능)에서 거절될 수 있다. 거절되면 기기 기능을 보강한다.
- **범위**: 알림, 후원, 음성 기도는 넣지 않는다 (AGENTS.md §3).
- **계정 삭제**: 계정, 프로필, 기도 기록을 즉시 지운다. 이용자와 연결되지 않는 `prayer_events`는 남긴다. SECURITY.md가 남겨 둔 보존 정책 결정이다.
