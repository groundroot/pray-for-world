# Pray for World — MVP Roadmap

> **Every Nation. Every Language. Every Day. Pray for World.**

MVP 0.1의 범위와 단계별 실행 계획을 정의한다.
핵심은 **"세계를 보고 → 기도하고 → 기록하고 → 대시보드로 돌아보는"** 개인 기도 경험의 완성이다.

---

## 1. MVP 0.1 목표

- 로그인한 사용자가 국가를 선택해 기도하고, 그 기록을 개인 대시보드에서 확인할 수 있는 최소 경험.
- **오직 개인 기도 추적**에 집중. 이후 기능(음성, AI, 소셜, 선교 네트워크, 후원)은 아키텍처 경계만 준비.

### 핵심 사용자 플로우

```text
Login
→ Country List
→ Country Detail
→ Prayer Topics
→ Start Prayer
→ Prayer Timer
→ Finish Prayer
→ Save Prayer Session
→ My Prayer Dashboard
```

---

## 2. MVP 0.1 범위

### 포함 (In Scope)

- [x] 회원가입/로그인: Google, Apple, Email (Magic Link)
- [x] 국가 DB: 약 195개국 기본 데이터 (코드·국기·인구·지역·수도)
- [x] 국가 목록 / 국가 상세 페이지 (기본정보·종교·선교·박해 지표)
- [x] 기도제목(Prayer Topics) 표시 (ko/en 번역)
- [x] Prayer Mode: Silent Prayer / Read Prayer + 타이머
- [x] Prayer Session 저장 (국가·시간·날짜·mode)
- [x] My Prayer Dashboard: 기도일 수, 국가 수, 총 기도 시간, 세션 수
- [x] PWA: manifest + service worker + 설치 가능
- [x] 모바일 우선 반응형 UI
- [x] 다국어: 한국어 / English (UI + 콘텐츠)

### 제외 (Out of Scope — 명시적)

- AI (DeepSeek, Qwen, GLM, MiniMax, 번역·STT 전부)
- 음성 기도 / 공개 텍스트 기도
- 후원(Donation)
- Mission Partner / 선교사 계정 / 인증
- 교회 / 단체 / 교회 대시보드
- 실시간 기도 맵
- 글로벌 기도 피드(Feed)
- 스트릭(Streak) / 기도 캘린더 / 캠페인 / 알림
- Kakao / Naver 로그인

---

## 3. MVP 0.1 작업 분해

### Phase 0 — 기반 셋업

| 작업 | 산출물 |
|---|---|
| Next.js + TypeScript + Tailwind + shadcn/ui 셋업 | 앱 스캐폴드 |
| Supabase 프로젝트 + 마이그레이션 기반 | `supabase/migrations/` |
| 스키마 마이그레이션 (sources → 국가·참조 → 지표 → 기도제목 → 세션 순) | DB 스키마 |
| RLS 정책 전부 적용 (published 게이트 포함) | 보안 기반 |
| PWA 셋업 (manifest, service worker) | 설치 가능 |
| 다국어 셋업 (ko/en 접두어 라우팅, UI 문자열) | i18n 기반 |

### Phase 1 — 인증

| 작업 | 산출물 |
|---|---|
| Supabase Auth 연동 | Google / Apple / Email 로그인 |
| `profiles` 자동 생성 트리거 | 로그인 시 프로필 |
| 인증 미들웨어/가드 (서버 세션 검증) | 보호된 라우트 |
| 로그인/로그아웃 UI | `[locale]/(auth)` 페이지 |

### Phase 2 — World (국가)

| 작업 | 산출물 |
|---|---|
| 195개국 시드 데이터 (코드·국기·인구·지역·수도) | `countries` |
| ko/en 국가명 번역 시드 (ISO 코드 canonical + 로케일별 slug) | `country_translations` |
| Country List 페이지 (검색·필터) | `/ko/world` |
| Country Detail 페이지 (기본정보·종교·선교·박해) | `/ko/world/[code]` |
| SSG/ISR 구성 (published 상태만) | 공개 페이지 캐싱 |

### Phase 3 — Prayer (기도)

| 작업 | 산출물 |
|---|---|
| 기도제목 데이터 + 번역 (우선 30개 핵심 국가) | `prayer_topics` |
| Country Detail에 기도제목 섹션 | 기도제목 표시 |
| Prayer Mode 화면 (Silent/Read) | `/ko/pray/[code]` |
| 기도 타이머 (클라이언트, 오프라인 지원) | 시작·종료·경과 표시 |
| 세션 저장 (서버 검증: user_id 서버 설정, duration/시각 일치, client_id 멱등성) | `prayer_sessions` |
| 저장 실패 시 재시도 UI (오프라인 큐는 V1.1+) | 오프라인 대응 |

### Phase 4 — Dashboard (개인 현황)

| 작업 | 산출물 |
|---|---|
| 기도일 수 / 국가 수 / 총 시간 / 세션 수 집계 (profiles.timezone 기준, created_at 집계) | 개인 대시보드 |
| 최근 기도 목록 | 최근 세션 표시 |
| (선택) 기도한 국가 표시 | 국가 리스트/지도 기초 |

### Phase 5 — 마감 (출시 준비)

| 작업 | 산출물 |
|---|---|
| CI (lint, typecheck, build) | 품질 게이트 |
| RLS/보안 체크리스트 점검 | SECURITY.md §12 |
| 30개 핵심 국가 콘텐츠 검증 | 콘텐츠 완성 |
| Closed Beta (약 100~300명) | 피드백 수집 |
| Vercel 배포 | 프로덕션 오픈 |

---

## 4. 페이지·라우트 맵 (MVP 0.1)

```text
/                           → 로케일 감지 후 /ko 또는 /en으로 리다이렉트
/ko | /en                   → Hero + START PRAYING (로그인 유도)
/ko/login | /en/login       → Google / Apple / Email 로그인
/ko/world                   → Country List
/ko/world/[code]            → Country Detail (code = ISO 3166-1 alpha-2, 예: /ko/world/sd)
/ko/pray/[code]             → Prayer Mode (Silent / Read) + Timer
/ko/pray/finish             → 완료 확인 → 세션 저장
/ko/dashboard               → My Prayer Dashboard
/ko/settings                → 프로필·언어 (선택)
```

- **라우팅 원칙**: 로케일 접두어(`/ko`, `/en`) + 국가는 **ISO 코드 canonical**(`country_translations.slug`는 SEO 보조). → ARCHITECTURE.md §8.
- 로그인 불필요: `/`, `/ko`, `/en`, `/ko/world`, `/ko/world/[code]` 읽기 가능.
- 로그인 필수: `/ko/pray/*`, `/ko/dashboard`.
- 미로그인 사용자가 PRAY NOW를 누르면 로그인으로 리다이렉트.
- **상태 전달 방식**: `/pray/[code] → /pray/finish` 간 기도 상태(국가 code, started_at, ended_at, duration, mode, client_id)는 **서버 세션(쿠키)이 아닌 클라이언트 상태(URL 쿼리 또는 세션 스토리지)로 전달**한다. 세션 저장 API는 `client_id` 멱등성으로 재제출을 방지한다.

---

## 5. 데이터 시드 전략

### 5.1 국가 기본 데이터

- 195개국: 코드(ISO 3166-1), 국기 이모지, 수도, 인구, 지역/하위 지역, 좌표(국가 중심점).
- 신뢰할 수 있는 공개 데이터셋(예: UN M49, 공개 CSV)에서 시드 → `countries` + ko/en `country_translations`.
- MVP는 **기본 정보만**. 종교·선교·박해 상세는 30개 핵심 국가부터 채운다.

### 5.2 우선 30개 핵심 국가 (계획서 §47)

북한, 중국, 인도, 네팔, 파키스탄, 아프가니스탄, 이란, 이라크, 시리아, 예멘, 수단, 소말리아, 나이지리아, 미얀마, 라오스, 베트남, 인도네시아, 방글라데시, 튀르키예 등.

- 이 국가들은 `is_priority = true`로 표시 → Country of the Day / Urgent Prayer 노출 기반(향후).
- 기도제목·선교·박해 데이터를 **먼저** 심층 구축.

### 5.3 기도제목

- 국가별 4~10개 기도제목. ko/en 번역.
- 카테고리: church, mission, persecution, disaster, children, refugees, peace, other.
- 출처·검증 정책 준수 (계획서 §33, SECURITY.md §6).

---

## 6. 콘텐츠·다국어 전략 (MVP)

- UI 문자열: ko/en 모두 수동 번역.
- 국가·기도제목 콘텐츠: ko/en 수동 번역으로 시작 (AI 번역은 V1.5+).
- 폴백 규칙: `ko → en → 원문`.
- 비로그인: 브라우저 언어 감지, 기본 `ko`.

---

## 7. PWA·모바일 우선 (MVP)

- 화면 기준: 390px(모바일) → 768px(태블릿) → 1440px(데스크톱).
- 하단 네비게이션: `World / Pray Now / Dashboard` (계획서 §40 참고, MVP 축소판).
- **오프라인 범위 (결정)**: 기도 타이머 화면만 오프라인 지원. 세션 저장은 오프라인 큐 없이 **재시도 UI**(IndexedDB 큐는 V1.1+). 인증 후 `/pray` 진입은 온라인에서.
- PWA 캐시에 개인 데이터(세션 목록) 미포함 (SECURITY.md §13).
- `manifest.ts`: name, icons, theme_color(Deep Navy #06121E), display: standalone.

---

## 8. 성공 기준·KPI (MVP 0.1)

- **North Star**: Weekly Active Prayers (주간 기도 참여자 수)
- MVP 측정 항목:
  - 기도 세션 수
  - 기도 분(minutes)
  - 기도한 국가 수
  - 7일 재방문(7-Day Prayer Retention)
  - 국가별 기도 커버리지

### 데이터 수집

- **Supabase 이벤트 로그 저장 위치**: 전용 `app_events` 테이블(또는 별도 이벤트 스키마)에 세션 저장 이벤트 기록. `user_id`, `country_id`, `duration_seconds`, `created_at`만 저장(기도 내용·개인정보 미포함). PII 없는 메타데이터만.
- (선택) Vercel Analytics. 개인정보(PII) 미수집 원칙 유지.
- 보존 정책: `app_events`는 집계 목적 외 사용 금지, 보존 기간 설정(예: 90일) 후 삭제.

---

## 9. 출시 후 로드맵 (확장 순서)

| 버전 | 핵심 기능 |
|---|---|
| **V1.1** | Kakao/Naver 로그인, Prayer Streak, 알림, 기도 캘린더 |
| **V1.5** | 음성 기도(녹음·저장·공개 범위), STT, AI 자동 번역, Prayer Feed, Prayer Campaign |
| **V2** | 선교사 계정, 교회/단체, Church Dashboard, 공개 디스플레이, Prayer Room |
| **V3** | 글로벌 선교 네트워크, Mission Partner API, 글로벌 기도 캠페인, 고급 선교 데이터 플랫폼 |

각 단계는 이 문서 시리즈(ARCHITECTURE / DATABASE_SCHEMA / SECURITY / AI_ARCHITECTURE)의 경계 위에 추가된다.

---

## 10. 리스크와 대응

| 리스크 | 대응 |
|---|---|
| 콘텐츠(기도제목·국가 정보) 품질/출처 | 에디터 검토 프로세스, Source 시스템, 30개국 우선 |
| 박해지역 정보의 안전 | SECURITY.md 준수(비공개 기본·출처 표시·민감 지역 자동 비공개) |
| 다국어 운영 비용 | AI 번역(V1.5) + 에디터 검증 하이브리드 |
| Vendor lock-in (Supabase) | repository 추상화, 표준 PostgreSQL, 마이그레이션 관리 |
| PWA 오프라인 UX | 타이머 오프라인 동작 + 저장 실패 시 재시도 UI (MVP). 오프라인 큐는 V1.1+ |
| 데이터 정확성(박해 지수 등) | 출처·기준 연도 명시, 자체 판단 표현 금지 |

---

## 11. MVP 0.1 완료 정의 (Definition of Done)

- [x] 핵심 플로우(로그인→국가→기도→저장→대시보드)가 배포 환경에서 동작
- [x] 195개국 기본 데이터 + 30개 핵심 국가 상세 콘텐츠
- [x] ko/en 다국어 지원 (로케일 접두어 라우팅)
- [x] RLS·보안 체크리스트 통과 (role 방지, published 게이트, 세션 입력 검증)
- [x] PWA 설치·오프라인 타이머 동작 (세션 저장은 재시도 UI)
- [x] CI 게이트(lint·typecheck·build) 통과
- [ ] Closed Beta 피드백 반영 완료 (배포 후 진행)
