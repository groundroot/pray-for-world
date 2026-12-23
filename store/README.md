# 스토어 등록 준비

목표: 2027년 1월에 App Store와 Google Play 중 먼저 통과하는 쪽부터 공개한다.

| 자료 | 위치 |
|---|---|
| 이름, 설명, 키워드 (한/영) | `listing/ko.md`, `listing/en.md` |
| Google Play 신고 답안 | `forms/google-play.md` |
| App Store 신고 답안, 심사 메모 | `forms/app-store.md` |
| 스크린샷 | `screenshots/ios`, `screenshots/android` |
| 아이콘, 대표 이미지 | `graphics/` |
| iPhone 앱 | `../mobile/ios` |
| Android 앱 설정 | `../mobile/android/twa-manifest.json` |

스크린샷의 기도 기록은 예시 자료다. 기도제목을 추가로 공개하면 "196개 나라 가운데 30개" 문구가 바뀌므로 `5-world`, `6-globe`를 다시 찍는다.

두 앱 모두 배포된 웹사이트를 보여 준다. **사이트를 배포하기 전에는 앱에도 옛 화면이 나온다.**

## 일정

Google의 새 개인 계정은 테스터 12명이 14일 연속 참여한 뒤에야 정식 공개를 신청할 수 있다. 그래서 Google 쪽 준비가 전체 일정을 정한다.

| 시기 | 할 일 |
|---|---|
| 12월 24–31일 | Google Play 계정 만들기와 본인 확인, 실제 Android 폰으로 기기 확인, 테스터 12명 이상 모으기(중간 이탈에 대비해 15명 권장), 앱 ID·도메인·문의 이메일 정하기, 사이트 배포, 데이터베이스 반영, 실제 로그인 시험 |
| 1월 4–8일 | iPhone 앱 업로드와 심사 제출, Android 비공개 테스트 시작 |
| 1월 18–22일 | 14일을 채운 뒤 Google 정식 공개 신청 |
| 1월 말 | 통과한 스토어부터 공개 |

Android 비공개 테스트를 1월 12일 이후에 시작하면 심사 기간 때문에 1월 공개가 어렵다.

## 1. 웹사이트

- [ ] 변경 사항을 배포한다.
- [ ] Vercel 환경 변수: `NEXT_PUBLIC_APP_URL`, `NEXT_PUBLIC_OPERATOR_NAME`, `NEXT_PUBLIC_SUPPORT_EMAIL`, `NEXT_PUBLIC_LEGAL_EFFECTIVE_DATE`
- [ ] Supabase SQL Editor에서 `0018` → `0021`을 순서대로 실행한다.
- [ ] 기도제목을 검토한 뒤 `supabase/drafts/publish_prayer_topics.sql`을 실행한다.
- [ ] Google 로그인: Google Cloud에서 웹용 OAuth 클라이언트를 만들고 Supabase에 넣는다. 게시 상태를 **프로덕션**으로 바꾼다. 테스트 상태에서는 이용자가 제한될 수 있다.
- [ ] Apple 로그인: Apple Developer에서 App ID에 Sign in with Apple을 켜고, Services ID와 키(`.p8`)를 만들어 Supabase에 넣는다. **비밀 키는 6개월마다 새로 만들어야 한다.** 놓치면 Apple 로그인이 멈춘다.
- [ ] 두 서비스의 리턴 URL은 `https://<Supabase 프로젝트>.supabase.co/auth/v1/callback`이다.
- [ ] Redirect URLs에 `https://<도메인>/**`와 `prayforworld://auth-callback`을 넣는다.
- [ ] 로그인 → 기도 저장 → 계정 삭제를 실제 계정으로 한 번씩 해 본다.

도메인을 바꾸려면 앱을 올리기 전에 바꾼다. 고칠 곳은 `mobile/capacitor.config.json`, `mobile/android/twa-manifest.json`이다.

## 2. iPhone

1. `cd mobile && npm ci && npx cap sync ios && npx cap open ios`
2. Xcode → Signing & Capabilities에서 Team을 고른다.
3. App Store Connect에서 새 앱을 만들고 같은 Bundle ID를 고른다.
4. Product → Archive → Distribute App → App Store Connect.
5. TestFlight로 실제 iPhone에서 로그인과 저장을 확인한 뒤 심사에 낸다.

## 3. Android

1. 사이트를 먼저 배포한다. 아이콘과 매니페스트를 사이트에서 가져온다.
2. `cd mobile/android && npx @bubblewrap/cli update --skipVersionUpgrade`
   처음 실행하면 JDK와 Android SDK를 내려받겠다고 묻고 사용권 동의를 받는다.
   이어서 서명 키를 **한 번만** 만든다. `update`와 `build`는 키를 만들지 않는다.
   `"$(find ~/.bubblewrap/jdk -name keytool | head -1)" -genkeypair -keystore android.keystore -alias android -keyalg RSA -keysize 2048 -validity 20000`
3. `npx @bubblewrap/cli build`
   `build`가 `android.keystore`와 그 비밀번호를 묻는다.
4. `android.keystore`와 비밀번호를 비밀번호 관리자에 보관한다. Git에는 올라가지 않는다.
5. Play Console에서 앱을 만들고 `app-release-bundle.aab`를 비공개 테스트에 올린다.
6. Play Console → 앱 무결성 → 앱 서명에서 SHA-256 지문을 복사한다.
7. Vercel에 `ANDROID_PACKAGE_NAME`과 `ANDROID_CERT_SHA256`을 넣고 다시 배포한다. 업로드 키 지문도 쉼표로 이어 넣는다. 지문이 맞지 않으면 앱 위에 주소창이 보인다.
8. 테스터 12명이 참여 링크로 들어와 14일 동안 나가지 않아야 한다.

## 결정이 필요한 것

- 앱 ID: 지금은 `com.groundroot.prayforworld`. 첫 업로드 뒤에는 바꿀 수 없다.
- 도메인: 지금은 `pray-for-world-eight.vercel.app`.
- 공개할 운영자 이름, 문의 이메일, 시행일.
- 로그인 없이 기도 타이머를 쓰게 할지 (`forms/app-store.md`의 거절 위험 2번).
- 출시할 나라. 유럽연합에 내면 Apple이 판매자(trader) 여부를 묻는다.

## 확인되지 않은 것

- Android는 설정 파일로 프로젝트가 생성되는 것까지만 확인했다. 실제 빌드는 하지 않았다.
- 개인정보처리방침과 약관은 초안이다. 기도 기록은 종교적 신념을 드러낼 수 있어 한국 개인정보보호법의 별도 동의가 필요한지 검토해야 한다.
- Open Doors 수치와 지구 텍스처의 앱 사용 권한을 확인해야 한다.
