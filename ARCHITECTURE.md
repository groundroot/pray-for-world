# Pray for World — Architecture

> **Every Nation. Every Language. Every Day. Pray for World.**

본 문서는 Pray for World 플랫폼의 전체 시스템 아키텍처를 정의한다.
MVP 0.1(개인 기도 추적)을 시작점으로, 장기적으로 글로벌 기도 네트워크 플랫폼으로 확장 가능한 구조를 설계하는 것을 목표로 한다.

---

## 1. 아키텍처 원칙

1. **Vendor Lock-in 방지**
   - Supabase API를 직접 도메인 코드에서 호출하지 않고, `data-access layer`(repository 패턴)로 감싼다.
   - AI 제공자는 `AI provider abstraction`(AI_ARCHITECTURE.md 참고)으로 감싼다.
   - 핵심 데이터는 표준 PostgreSQL 스키마로 설계한다.

2. **Security by Default**
   - 모든 데이터 접근의 1차 방어선은 **Supabase RLS(Row Level Security)**다.
   - 서버 코드에서도 RLS를 우회하는 경로는 관리자 전용 `service role`로 한정한다.

3. **Multilingual by Design**
   - 번역이 필요한 콘텐츠는 `*_translations` 테이블 패턴으로 처음부터 설계한다. (DATABASE_SCHEMA.md 참고)

4. **Mobile-first, PWA-first**
   - 첫 화면 기준은 모바일이며, PWA는 1등 시민(first-class citizen)으로 취급한다.
   - 데스크톱·교회 디스플레이는 반응형으로 확장한다.

5. **AI는 서버에서만**
   - AI 호출(번역·STT·분류)은 전부 서버 측에서 수행한다. 클라이언트에서 API 키나 AI 서비스에 직접 접근하지 않는다.

6. **정보 소비가 아닌 기도 행동 중심**
   - Country 정보 → 기도제목 → `PRAY NOW` → 기록 → 대시보드의 흐름을 최우선으로 한다.

---

## 2. 기술 스택 (MVP 0.1)

| 영역 | 기술 | 비고 |
|---|---|---|
| Framework | Next.js (App Router) | SSR/SSG + 서버 액션 |
| Language | TypeScript | strict mode |
| UI | Tailwind CSS + shadcn/ui | Radix 기반 컴포넌트 |
| Backend | Supabase | PostgreSQL + Auth + Storage |
| DB | PostgreSQL | RLS 필수 적용 |
| Auth | Supabase Auth | OAuth(Google, Apple) + Email/Magic Link |
| Storage | Supabase Storage | 향후 음성·이미지용 |
| Deployment | Vercel | Edge/Serverless |
| PWA | next-pwa (Workbox) | manifest + service worker |

### 향후 도입 예정 (MVP 0.1 제외)

- AI 번역 / STT → AI_ARCHITECTURE.md 참고
- Realtime Prayer Map → Supabase Realtime
- 결제(Donation) → 외부 결제 제공자(Stripe 등)
- 모바일 앱(React Native/Expo 또는 Capacitor) → PWA 검증 후 결정

---

## 3. 시스템 개요

```text
[ Client: Next.js PWA (모바일 우선) ]
        │
        │ HTTPS
        ▼
[ Vercel: Server Components / Route Handlers / Server Actions ]
        │
        ├── server-side AI abstraction (향후)
        ├── server-side translation (향후)
        ▼
[ Supabase ]
   ├── PostgreSQL (+ RLS)
   ├── Auth (OAuth / Magic Link)
   ├── Storage (음성·이미지, 향후)
   └── Realtime (기도 맵, 향후)
```

### 데이터 접근 규칙

- **공개 읽기**(국가·기도제목): **published 상태만** RLS로 조회 허용(anon/authenticated 모두). draft/archived는 접근 불가. 정적 페이지는 SSG로 캐시.
- **개인 쓰기**(기도 세션): RLS로 본인만 INSERT/SELECT/DELETE. update 없음. `user_id`는 서버가 인증 세션에서 설정.
- **집계 데이터**(“현재 N명이 기도 중”): 민감 정보를 노출하지 않는 RLS-safe 집계 뷰/함수 사용. 클라이언트가 개별 세션을 열거할 수 없어야 한다.
- **관리자 작업**: `service role` 키는 서버(route handler/server action)에서만 사용하며, 반드시 관리자 권한 검증을 거친다. 관리자 API는 `profiles.role`을 서버에서 재확인하고, `role` 변경은 전용 관리자 경로로만 수행한다.

---

## 4. 모노리스(Monolith) 도메인 구조

MVP 단계에서는 단일 Next.js 애플리케이션 안에 **도메인 중심 폴더 구조**를 사용한다.
도메인 경계를 명확히 해 두면 이후 웹/모바일 분리 시 로직 이전이 쉽다.

```text
src/
├── app/                      # Next.js App Router (라우트 = 페이지)
│   ├── [locale]/             # 로케일 접두어 (/ko/..., /en/...)
│   │   ├── (auth)/           # 로그인 전용 레이아웃
│   │   │   └── login/
│   │   ├── (main)/           # 인증 후 메인 레이아웃 (하단 nav)
│   │   │   ├── world/        # Country List / Country Detail
│   │   │   ├── prayer/       # Prayer Mode / Timer
│   │   │   └── dashboard/    # My Prayer Dashboard
│   │   ├── layout.tsx
│   │   └── page.tsx          # 로케일 홈 (Hero)
│   ├── layout.tsx
│   ├── manifest.ts           # PWA manifest
│   └── (route redirect)      # / → 로케일 감지 리다이렉트
├── components/               # 공용 UI (shadcn/ui 기반)
├── features/                 # 도메인별 모듈
│   ├── auth/
│   ├── world/                # 국가 목록/상세/기도제목
│   ├── prayer/               # 기도 모드, 타이머, 세션 저장
│   └── dashboard/            # 개인 기도 현황
├── lib/
│   ├── data-access/          # ★ Supabase/DB 접근 래퍼 (repository)
│   │   ├── countries/
│   │   ├── prayer-topics/
│   │   └── prayer-sessions/
│   ├── supabase/             # client / server / admin 클라이언트 생성
│   ├── ai/                   # ★ AI provider abstraction (0.1은 stub)
│   ├── i18n/                 # 다국어/번역 헬퍼
│   └── utils.ts
├── types/                    # 공유 타입 (DB row 타입)
└── config/                   # 사이트/기능 설정
```

### 도메인 vs 기술 관심사 분리 규칙

- `features/` 안에서는 `lib/data-access/`의 repository만 사용한다. Supabase 클라이언트를 직접 import하지 않는다.
- 예외: 인증 상태 확인(`lib/supabase`)은 전역에서 허용.
- 화면 컴포넌트는 데이터를 직접 fetch하지 않고, `features/`의 서버 함수/훅이 제공하는 데이터를 받는다.

---

## 5. 핵심 도메인 (Context Map)

```text
┌─────────────────────────────────────────────┐
│  World (공개)                                │
│  · 국가 기본정보·종교·선교·박해·위기            │
│  · 다국어 번역 콘텐츠                         │
└───────────────┬─────────────────────────────┘
                │ country_id
┌───────────────▼─────────────────────────────┐
│  Prayer (사용자 중심)                        │
│  · 기도제목 (공개, 번역됨)                    │
│  · Prayer Session (개인 기록)                │
│  · Prayer Entry (텍스트/음성, 향후)           │
└───────────────┬─────────────────────────────┘
                │ user_id
┌───────────────▼─────────────────────────────┐
│  Dashboard (개인)                            │
│  · 집계: 기도일·국가 수·시간·세션 수           │
└─────────────────────────────────────────────┘
```

**향후 추가 컨텍스트**(설계에 여지만 남김): Mission Partner, Church/Organization, Campaign, Donation, Moderation, Sources.

---

## 6. 데이터 흐름 — MVP 0.1 유저 플로우

```text
Login
  → /ko/world (Country List, SSG + 로케일별 번역)
  → /ko/world/[code] (Country Detail, code = ISO 3166-1 alpha-2)
  → 기도제목 섹션 (Prayer Topics)
  → /ko/pray/[code] (Prayer Mode: Silent / Read)
  → Prayer Timer (클라이언트 상태, 오프라인 동작)
  → Finish Prayer
  → POST /api/prayer-sessions (서버 검증 + RLS INSERT)
  → /ko/dashboard (집계 조회)
```

### 1) 로그인

- Supabase Auth. Google / Apple OAuth + Email Magic Link.
- 로그인 성공 시 `auth.users` → `profiles` 자동 생성(trigger).
- 미로그인 사용자도 World 영역(국가·기도제목)은 읽기 가능.

### 2) Country List / Detail

- 서버 컴포넌트에서 `getCountries(locale)` repository 호출.
- 로케일별 번역 조회(없으면 fallback 언어로 대체).
- `generateStaticParams`로 SSG. 국가 DB 변경 시 ISR(Incremental Static Regeneration) 또는 DB 캐시 무효화.

### 3) Prayer Mode / Timer

- 타이머는 **클라이언트 상태**로 동작(PWA 오프라인 대응).
- 기도 방식: `Silent Prayer` / `Read Prayer` (MVP). `My Prayer`는 텍스트/음성 기능과 함께 후속 버전.

### 4) Save Prayer Session

- 세션 저장은 `prayer_sessions` INSERT (RLS: `auth.uid() = user_id`).
- **`user_id`는 클라이언트 입력이 아니라 인증 세션에서 서버가 설정**한다.
- 서버 검증 필수 항목: `duration_seconds`(정수 1~86400), `started_at <= ended_at`, `started_at`/`ended_at` 차이와 `duration_seconds`의 일치(허용 오차 내), `country_id`(published 국가 존재), `mode`(silent/read).
- `client_id`(클라이언트 생성 UUID)로 멱등성 보장 → `unique (user_id, client_id)` + `on conflict do nothing`.
- 오프라인 저장 정책: **MVP는 오프라인 큐 없이 "재시도" 방식**. 실패 시 사용자에게 저장 실패를 안내하고 재시도 버튼 제공(오프라인 큐는 V1.1+에서 IndexedDB로 도입).

### 5) My Prayer Dashboard

- 본인 세션 집계: 기도일 수, 국가 수, 총 기도 시간, 세션 수.
- **기도일 집계는 `profiles.timezone` 기준**(집계 기준 시각은 `created_at`). → DATABASE_SCHEMA.md §5.
- 집계는 RLS-safe 방식으로: `security definer` 함수 또는 개인용 집계 뷰(자신의 행만 보는 RLS 정책).

---

## 7. 서버 vs 클라이언트 컴포넌트 전략

| 목적 | 사용 |
|---|---|
| 국가 목록·상세 (공개, SEO 대상) | Server Component + SSG/ISR |
| 다국어 콘텐츠 랜더링 | Server Component (서버에서 번역 조회) |
| Prayer Timer | Client Component (실시간 카운트) |
| 로그인 폼 | Client Component |
| Dashboard 집계 | Server Component + 필요 시 Client hydration |

- `"use client"`는 상호작용이 필요한 컴포넌트로 최소화한다.
- 서버 액션(Server Actions)을 세션 저장 등에 활용하되, 성능·캐시 이슈가 확인되면 Route Handler로 전환한다.

---

## 8. 다국어(i18n) 아키텍처

- **라우팅 방식 확정**: Next.js **로케일 접두어 라우트**(`/ko/...`, `/en/...`)를 사용한다.
  - `/ko/world` → 한국어 국가 목록, `/en/world` → 영어 국가 목록.
  - `/`은 브라우저 언어 감지 후 해당 로케일로 리다이렉트 (기본 `ko`).
  - 로케일은 URL 세그먼트가 canonical이므로, 쿠키/헤더는 초기 리다이렉트 판단에만 사용하고 **URL을 우선**한다.
- **국가 식별자는 ISO 3166-1 alpha-2 코드를 canonical로 사용**한다.
  - `/ko/world/[code]` (예: `/ko/world/sd`), `/en/world/[code]`.
  - `country_translations.slug`(로케일별 슬러그)는 SEO 보조용이며 조회 키는 `countries.code`.
  - `unique (locale, slug)` 제약으로 슬러그 충돌 방지(DATABASE_SCHEMA.md §4.2).
- UI 문자열: 로케일별 문자열 파일(`messages/ko.json`, `messages/en.json`).
- DB 콘텐츠: `*_translations` 테이블 (DATABASE_SCHEMA.md §3 참고).
- 번역 조회 전략:
  1. 사용자 로케일로 조회
  2. 없으면 fallback 로케일(`en`)로 조회
  3. 없으면 원문/자동 번역 상태 표시(`AI TRANSLATED` 배지, 향후)
- 로케일은 `profiles.locale`에 저장하며, 비로그인 시 브라우저 언어 감지.

### 언어 로드맵

- **MVP**: 한국어, English
- **V1.5+**: Español, Português, 中文, 日本語, Bahasa Indonesia
- **V3**: 주요 20개 이상 언어 (AI 번역 병행)

---

## 9. PWA 아키텍처

- `next-pwa`(Workbox) + `app/manifest.ts`.
- **MVP 오프라인 범위 (결정)**: **기도 타이머 화면만 오프라인 지원**한다.
  - 타이머 화면(`[locale]/pray/[code]` 진입 후)은 프리캐시되어 오프라인에서 시작·진행·종료 가능.
  - **세션 저장은 오프라인 큐 없이 "재시도" 방식**: 저장 실패 시 사용자에게 안내하고 재시도 버튼 제공. (IndexedDB 오프라인 큐는 V1.1+)
  - 인증이 필요한 `/pray` 진입은 온라인에서 로그인 후에 가능. 오프라인 재진입은 세션이 유효한 동안에 한정(세션 쿠키 만료 시 재로그인 필요).
- 나가는 경로: 캐시 후 네트워크(`stale-while-revalidate`) → 공개 콘텐츠(국가·기도제목) 빠른 로드.
- **PWA 캐시/로컬 저장에 개인 데이터(세션 목록 등)는 포함하지 않는다.** (SECURITY.md §13)
- 설치 기준: manifest + service worker + HTTPS(Vercel 기본).

---

## 10. 보안 아키텍처 요약

상세 내용은 SECURITY.md 참고. 핵심 원칙:

1. **RLS가 유일한 권한 경계**: 모든 테이블에 RLS 정책 필수. 기본 deny.
2. **Service role 최소 사용**: 관리자 기능만. 관리자 인증은 앱 레벨에서 이중 검증.
3. **비공개 기본값**: 기도 콘텐츠는 기본 비공개. 공개는 명시적 선택.
4. **민감 위치 비노출**: 정확한 위치·선교사 신원은 저장/표시 금지 원칙.
5. **AI는 서버 전용**: 클라이언트에 AI 키/서비스 노출 금지.
6. **EXIF/GPS 제거**: 이미지 업로드 시(향후) 서버에서 스트립.

---

## 11. Vendor Lock-in 방지 전략

| Supabase 영역 | 추상화 방법 | 이전 가능 대상 |
|---|---|---|
| PostgreSQL | 표준 SQL, 뷰/함수 사용 | 모든 Postgres 호스트 (Neon, RDS 등) |
| Auth | Auth 서비스는 thin wrapper로 격리 | NextAuth, Clerk, 자체 JWT |
| Storage | 저장소 접근을 repository로 격리 | S3, Cloudflare R2 |
| Realtime | Supabase Realtime은 옵션으로 격리 | 웹소켓/SSE 자체 구현 |

- DB 접근은 반드시 `lib/data-access/`의 repository 인터페이스를 통한다.
- Supabase 특유 기능(RLS는 표준 SQL 문법이므로 예외)을 도메인 로직에 새지 않게 한다.

---

## 12. 배포 및 환경

### Vercel 배포

- 브랜치별 Preview 배포 + `main` 프로덕션 배포.
- 환경 변수:
  - `NEXT_PUBLIC_SUPABASE_URL`
  - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
  - `SUPABASE_SERVICE_ROLE_KEY` (서버 전용, 관리자 기능에만)
  - `NEXT_PUBLIC_APP_URL`

### Supabase 환경

- `local` / `staging` / `production` 프로젝트 분리.
- DB 마이그레이션은 **SQL 마이그레이션 파일**로 버전 관리한다(`supabase/migrations/`).
- RLS 정책·트리거·함수도 마이그레이션에 포함.

### CI/CD

- PR 시: `lint` + `typecheck` + `build` + (도입 시) 테스트.
- Supabase 마이그레이션은 스테이징 적용 후 프로덕션 승격.

---

## 13. 확장 경로 (Major Evolution Paths)

MVP 0.1에서 막혀 있지 않도록 경계를 유지하는 항목들:

| 확장 기능 | 준비 중인 설계 |
|---|---|
| 텍스트/음성 기도 | `prayer_entries` + `prayer_audio` 테이블, Storage 격리 |
| AI 번역 | `*_translations` 구조, AI provider abstraction |
| 실시간 기도 맵 | 집계 뷰 + Supabase Realtime 구독 (클라이언트는 집계만 수신) |
| Mission Partner | `profiles`에 인증 역할 확장, `missionaries`/`organizations` 테이블 |
| 교회 대시보드 | 조직 단위 집계 쿼리 확장 |
| Donation | 외부 결제 provider 격리 (결제 상태는 DB 이벤트로 수신) |
| 모바일 앱 | Next.js와 동일 repository 경계를 Expo/Capacitor가 재사용 가능하게 유지 |

---

## 14. MVP 0.1에서 하지 않는 것 (명시적 스코프 아웃)

- AI 사용 (DeepSeek, Qwen, GLM, MiniMax, 번역, STT 전부)
- 음성 기도 / 텍스트 기도 공개 기능
- 후원(Donation)
- Mission Partner / 선교사 계정
- 교회 / 단체 대시보드
- 실시간 기도 맵
- 기도 피드(Feed)
- 스트릭(Streak) / 캘린더 / 캠페인 (V1.1+)

이 기능들은 위 아키텍처의 경계 위에 추가만 하면 되도록 설계되어 있다.
