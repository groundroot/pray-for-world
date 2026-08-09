# Pray for World — Security

> **Every Nation. Every Language. Every Day. Pray for World.**

본 문서는 Pray for World의 보안 설계를 정의한다.
**사용자 개인정보 보호**와 **박해지역 선교사 안전**이 최우선 가치이며, 기술적 방어(RLS)와 운영 원칙(공개 기본값 비공개, 위치 일반화)이 함께 작동한다.

---

## 1. 보안 원칙

1. **Deny by Default**
   - 모든 테이블에 RLS를 켜고, 명시적 정책만 허용한다.
   - 모든 콘텐츠(기도 기록, 기도문)는 기본 **비공개**. 공개는 사용자의 명시적 선택.
2. **RLS가 권한 경계의 1차 방어선**
   - 앱 코드가 "권한을 기억"하는 대신 DB가 행 단위로 강제한다.
   - 서버 앱 코드는 RLS를 보조하는 계층(입력 검증, 로직)일 뿐이다.
3. **최소 정보 수집·표시**
   - 정확한 위치·선교사 신원·연락처는 수집하지 않거나 기본 비공개.
   - 공개 UI에는 국가/광역 수준까지만 노출.
4. **비밀은 서버에만**
   - `service role` 키, AI 키 등은 서버(환경 변수)에서만. `NEXT_PUBLIC_` 금지.
5. **클라이언트 입력 불신**
   - duration, visibility 등 모든 입력을 서버에서 재검증.
6. **박해지역 데이터는 출처 검증 필수**
   - 외부 인용(박해 지수 등)은 자체 판단으로 보이지 않게 출처·기준 연도·업데이트 날짜를 함께 표시.

---

## 2. Supabase Row Level Security (RLS)

### 2.1 기본 규칙

- 모든 테이블에 `enable row level security`를 적용한다. (미적용 = anon 접근 열림)
- 정책은 "누가 볼 수 있는가"의 관점에서 `using`, "누가 쓸 수 있는가"의 관점에서 `with check`를 작성한다.
- 사용자가 제출한 데이터에 접근 제어가 매번 재평가되도록, 정책은 함수(`auth.uid()` 등) 기반으로만 작성한다.

### 2.2 테이블별 정책 요약

| 테이블 | 정책 |
|---|---|
| `profiles` | 본인만 select/update. insert는 트리거 전용. **update 시 role 변경은 트리거로 차단** |
| `countries` / `country_translations` | **published 상태만** select 공개. write는 서비스 전용(정책 없음). |
| `religions`, `languages` | select 공개(명시적 정책). write 서비스 전용. |
| `country_religions`, `country_languages` | **published 국가 + published_at**만 select 공개. write 서비스 전용. |
| `mission_status`, `persecution_status` | **published 국가 + published_at**만 select 공개. write 서비스 전용. |
| `prayer_topics` / `prayer_topic_translations` | **published 상태만** select 공개. write 서비스 전용. |
| `prayer_sessions` | 본인만 insert/select/delete. update 없음. `user_id`는 서버 설정. |
| `sources` / `source_updates` | 서비스 전용(공개 조회 없음). |
| (향후) `prayer_entries` | 본인만 insert/select. 공개 시 moderation 후 일부만 공개. |
| (향후) `prayer_audio` | 소유자·공개 범위에 따라. Storage는 private bucket + 서명 URL. |

### 2.3 실수 방지 체크리스트

- [ ] 새 테이블마다 `enable row level security` 확인
- [ ] 공개 테이블도 write 정책은 별도 검토 (기본: 정책 없음 = deny)
- [ ] `select` 정책에 `auth.uid()` 비교 누락 확인
- [ ] **공개 테이블 select 정책에 `status='published'`/`published_at` 누락 확인**
- [ ] 정책을 `security definer` 함수로 우회하지 않았는지 검토 (필요 시 제한적 사용)

---

## 3. 사용자 개인정보 보호

### 3.1 수집·저장 최소화

- 저장하는 개인정보: 프로필(이름·아바타·로케일), 로그인 계정(Supabase Auth), 기도 기록.
- **수집하지 않는 것**: 정확한 GPS 좌표, 일상 위치 트래킹, 불필요한 연락처 정보.
- 위치가 필요한 경우(향후 Prayer Map): 도시/국가 수준으로 **일반화**하여 저장. 개인 좌표 저장 금지.

### 3.2 기도 기록의 공개 범위

MVP 0.1 기준 `prayer_sessions`는 본인 전용(비공개 기본).
공개 기능 도입 시(텍스트/음성 기도) 다음 단계로 확장:

```text
private      → 나만 보기
anonymous    → 사실(국가·시간)만 공개, 신원 비공개
community    → 인증 사용자 그룹 한정
public       → 전 공개 (moderation 후)
```

- `prayer_entries.visibility` 기본값 `private`.
- **비공개 → 공개는 사용자 명시적 행위**. 공개 → 비공개는 즉시 적용(RLS가 즉시 반영).

### 3.3 사용자 데이터 통제권 (향후 GDPR 대응)

사용자는 언제든 다음을 할 수 있어야 한다:

- 기도 기록 삭제 (soft delete + 영구 삭제 절차)
- 데이터 내보내기 (다운로드)
- 공개 범위 변경
- 계정 삭제 → `profiles` cascade, `prayer_sessions` 보존 정책 결정(익명화 vs 삭제) 명문화

### 3.4 익명 기도 (Anonymous Prayer)

- `anonymous` 공개는 프로필·이름·아바타를 노출하지 않는 **전용 뷰/쿼리**를 통해 조회.
- DB에는 `user_id`가 존재하지만, **공개 쿼리는 user_id를 반환하지 않도록** 쿼리 자체를 제한.

---

## 4. 박해지역 선교사 안전

> 정확한 위치·신원이 공개되면 박해지역의 기독교인·선교사가 위험해질 수 있다. 이 원칙은 논의 대상이 아니라 하드 제약이다.

### 4.1 공개 정책 (기본값)

```text
Country         : 공개
City            : 선택 (공개 기본이 아님)
Exact Location  : 절대 비공개 (수집 금지)
Missionary Name : 선택, 기본 비공개
Organization    : 선택, 기본 비공개
Contact         : 절대 비공개
```

### 4.2 기술 조치

- **GPS 메타데이터**: 이미지 업로드 시 서버에서 EXIF/GPS 스트립 (향후 업로드 기능에서 필수).
- **민감 지역 자동 감지**: 국가/지역 코드 기준 블랙리스트 + 플래그 → 해당 콘텐츠는 자동 비공개/모더레이션.
- **관리자 긴급 비공개**: 위험 상황 시 관리자가 게시물/콘텐츠를 즉시 비공개 처리 가능해야 함.
- **삭제 이력 관리**: 삭제된 게시물의 복구/감사 이력(`moderation_logs`) 보존.
- **역검색 방지**: 선교사 이름·조직이 검색엔진에 노출되지 않도록 공개 페이지 robots/sitemap 제외 처리.

### 4.3 기도제목 moderation

- 고위험 국가·지역의 기도제목은 **자동 공개 금지**, moderation 후 공개.
- 기도제목에 개인정보(이름·주소·연락처)가 포함되면 등록 시 차단.

---

## 5. 인증 (Supabase Auth)

- 제공: Google OAuth, Apple OAuth, Email Magic Link. (MVP. Kakao/Naver는 V1.1)
- 세션 쿠키: `httpOnly`, `secure`, `sameSite=lax` 설정.
- **서버에서 세션 검증**: 서버 컴포넌트/액션에서 `supabase.auth.getUser()`를 항상 호출. 쿠키만 보고 신뢰하지 않는다.
- Magic Link / OAuth 콜백은 상태 검증(CSRF 방지) 포함.

### 프로필 생성

- `auth.users` 생성 시 트리거로 `profiles` 자동 생성.
- `role` 컬럼은 사용자가 직접 변경 불가. DB 트리거(`prevent_role_change`)가 role 변경을 차단하고, 관리자 전용 경로로만 변경 가능(DATABASE_SCHEMA.md §4.1).

### 관리자(service role) 사용 절차

`service role` 키는 RLS를 우회하므로, **절대 일반 요청 경로에 쓰지 않는다.** 관리자 기능만 다음 절차로 수행한다:

1. 요청 수신 → 서버에서 `auth.getUser()`로 인증 확인.
2. **서버에서 `profiles.role` 재조회** → `admin`/`editor`만 통과. (클라이언트가 보낸 role 신뢰 금지)
3. 권한 검증 통과 시에만 `service role` 클라이언트로 DB 작업.
4. 관리자 작업은 감사 로그에 기록(§11).

> 일반 사용자 요청은 항상 anon/authenticated 키 + RLS 경로를 사용한다. `service role`은 관리자 API·시드·마이그레이션으로 한정.

---

## 6. 외부 데이터 및 출처 진실성

계획서 §10, §32–§33에 따라:

- 박해 지수·종교 비율 등은 **반드시 출처와 함께 표시**:
  - Source 이름 / 조직
  - 기준 연도
  - 업데이트 날짜
  - 데이터 제공기관
  - 해석 방법(간단히)
- 표시 예:

```text
Christian Persecution: EXTREME
Source: Open Doors, World Watch List 2026
Updated: 2026.01
```

- **데이터 파이프라인 원칙**: `Source → AI Classification → Editor Review → Publish`.
  AI가 검증 없이 데이터를 공개하지 않는다.
- 외부 데이터는 라이선스·이용약관 확인 후 사용. 공식 파트너십 필요 시 체결.

---

## 7. 공개 집계(향후 Prayer Map 등) 설계 방침

"지금 기도 중인 사람 수", "국가별 기도 수" 같은 **전역 집계**는 개별 사용자 행을 노출하면 안 된다.

- 전용 **집계 뷰** 또는 `security definer` **함수**로만 조회 (개별 행 반환 금지).
- 클라이언트가 세션 목록·사용자 정보를 나열할 수 없도록 스키마 단에서 차단.
- Realtime(향후)은 집계 결과만 채널로 전송. 원본 행은 전송 금지.
- 최소 집계 단위: 국가/도시 수준. 사용자 개인 수준 집계 금지.

---

## 8. 비밀 관리 (Secrets)

| 비밀 | 노출 위치 | 금지 |
|---|---|---|
| `SUPABASE_SERVICE_ROLE_KEY` | 서버 환경 변수(Vercel) | `NEXT_PUBLIC_`, 클라이언트 코드, git |
| `SUPABASE_ANON_KEY` | `NEXT_PUBLIC_` 허용(공개용) | git 이력 |
| AI provider API 키 (향후) | 서버 환경 변수 | 클라이언트 |
| Storage 서명 URL 키 | Supabase 관리 | 수동 노출 |

- `.env.local`은 gitignore. `.env.example`에 키 이름만 명시.
- CI/CD에 시크릿 복사 금지, Vercel Secrets/시크릿 매니저 사용.

---

## 9. 서버 입력 검증

클라이언트에서 온 모든 입력을 신뢰하지 않는다.

| 입력 | 검증 |
|---|---|
| `user_id` (세션 저장) | 클라이언트 입력 금지. 인증 세션(`auth.getUser()`)에서 서버가 설정. RLS `with check (user_id = auth.uid())` 병행. |
| `duration_seconds` | 정수, 1~86400 범위. `started_at`/`ended_at` 차이와 일치 여부(허용 오차)도 서버에서 검증. |
| `started_at`, `ended_at` | `started_at <= ended_at` 확인. DB check 제약 병행. |
| `client_id` | not null UUID. `unique (user_id, client_id)` 멱등성. |
| `country_id` | 존재하는 **published** 국가인지 확인. |
| `mode` | enum(`silent`, `read`) 확인. |
| `locale` | 허용 목록(ko, en) 확인. |
| visibility(향후) | enum 값 확인. |
| 이미지(향후) | MIME/크기/EXIF 검사 후 저장. |

- Zod(schemas)를 서버 바운더리에서 사용해 타입·범위 검증.
- SQL은 prepared statement/파라미터 바인딩만 사용(ORM/repository 내부).

---

## 10. 콘텐츠 moderation (향후 기능의 사전 규칙)

MVP 0.1에는 공개 기도문이 없으므로 moderation은 스키마만 준비한다.

금지 콘텐츠(계획서 §38):

- 정치 선동, 혐오(민족·종교·집단), 개인 공격
- 선교사 개인정보 노출, 민감 위치정보, 개인 연락처
- 폭력 선동, 허위 정보, 광고, 스팸, 사기성 모금

Moderation 파이프라인:

```text
User Submission → Automatic Safety Check → Risk Classification
→ Human Review (필요 시) → Publish
```

자동화 도구(금칙어, AI 분류)는 서버에서만 실행. 결과는 `moderation_status`로 저장.

---

## 11. 감사 및 모니터링

- **감사 로그**: 관리자 작업(콘텐츠 비공개, 계정 조치)은 `moderation_logs`/감사 테이블에 기록.
- **앱 로그**: 서버 측 로그는 개인정보(PII)를 기록하지 않는다. 기도 시간·국가 코드 같은 메타데이터만.
- **오류 처리**: 오류 메시지에 DB 스키마·키·사용자 정보를 노출하지 않는다.
- **모니터링**: Vercel Logs + Sentry(선택) + Supabase 로그. 의심 활동(대량 세션 생성 등) 알림.

---

## 12. 보안 체크리스트 (릴리즈 전)

- [ ] 모든 테이블 RLS 활성 + 정책 리뷰
- [ ] `profiles` role 변경 차단 트리거 동작 확인 (본인 계정 role 위조 시도 → 거부)
- [ ] anon 키로 민감 테이블·draft/archived 콘텐츠 접근 불가 확인 (supabase CLI local 테스트)
- [ ] 공개 테이블은 published 상태 + published_at 게이트 통과 확인
- [ ] service role 키가 서버 외부로 노출되지 않음
- [ ] 클라이언트 번들에 AI 키·service key 미포함
- [ ] 입력 검증(Zod) 적용 확인 (세션 저장: user_id 서버 설정, duration/started_at/ended_at 일치, client_id unique)
- [ ] 공개 콘텐츠에 개인정보·GPS·선교사 신원 미포함
- [ ] 쿠키 보안 속성(httpOnly, secure) 확인
- [ ] PWA 오프라인 저장(IndexedDB)에 민감 데이터 비저장(또는 최소화) — MVP는 오프라인 큐 미도입
- [ ] 로케일 접두어 라우트(`/ko`, `/en`) 검증: 로케일 파라미터 조작에도 fallback 동작 확인

---

## 13. PWA·클라이언트 보안

- Service Worker 캐시: 공개 콘텐츠만 캐시. 개인 데이터(세션 목록 등)는 캐시하지 않는다.
- MVP 오프라인 범위: 기도 타이머 화면만. **오프라인 세션 저장 큐(IndexedDB)는 MVP에 도입하지 않는다** — 저장 실패 시 재시도 UI만 제공. (큐는 V1.1+에서 재검토)
- 로그아웃 시 로컬 캐시·IndexedDB 정리.

---

## 14. 향후 AI 사용 시 보안

상세: AI_ARCHITECTURE.md §5 (보안) 참고. 핵심:

- AI 키는 서버 전용, provider는 서버에서만 호출.
- 음성/텍스트 기도문은 **개인정보 비식별화 후** AI 파이프라인에 전달.
- AI 번역 결과는 `is_ai_translated`로 명시, 사람 검증 시 `Human Verified`로 전환.
- AI 출력은 moderation을 거쳐 게시.
