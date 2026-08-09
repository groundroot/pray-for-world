<!-- BEGIN:nextjs-agent-rules -->

# This is NOT the Next.js you know

This version has breaking changes — APIs, conventions, and file structure may all differ from your training data. Read the relevant guide in `node_modules/next/dist/docs/` (resolved from this file's directory; in monorepos the `next` package may not be visible from the repo root) before writing any code. Heed deprecation notices.

This block is written and re-added by `next dev` — verify at `node_modules/next/dist/server/lib/generate-agent-files.js`. Removing it from a diff only re-creates the uncommitted change; committing it with your work keeps the tree clean.

<!-- END:nextjs-agent-rules -->

# AGENTS.md

> AI 에이전트(또는 새로 투입되는 개발자)가 이 저장소에서 작업할 때 반드시 지켜야 할 규칙과 컨텍스트.

---

## 1. 프로젝트 개요

**Pray for World** — 전 세계 그리스도인이 국가·민족을 위해 함께 기도하는 글로벌 기도 네트워크 플랫폼.

- 핵심 경험: **세계 현황 → 기도제목 발견 → 기도 → 기록 → 공유 → 지속적인 중보기도**
- 핵심 문장: *Every Nation. Every Language. Every Day. Pray for World.*

**현재 상태**: MVP 0.1 (개인 기도 추적) 설계 완료, 구현 진행 중(Phase 0 기반 셋업).

---

## 2. 필수 문서 (작업 전 반드시 읽기)

| 문서 | 내용 | 작업 시 |
|---|---|---|
| `ARCHITECTURE.md` | 시스템 아키텍처·폴더 구조·데이터 흐름 | 모든 구현 |
| `DATABASE_SCHEMA.md` | 스키마·RLS·마이그레이션 전략 | DB 작업 |
| `SECURITY.md` | RLS·개인정보·선교사 안전 원칙 | 모든 구현 (특히 데이터 접근) |
| `AI_ARCHITECTURE.md` | AI provider abstraction (구현 금지, MVP) | AI 관련 작업 |
| `MVP_ROADMAP.md` | MVP 0.1 범위·작업 분해·완료 정의 | 모든 구현 |

> **예외 없음**: DB 스키마, 데이터 접근, 공개 콘텐츠 관련 작업은 `DATABASE_SCHEMA.md`와 `SECURITY.md`를 먼저 읽을 것.

---

## 3. MVP 0.1 범위 (절대 준수)

### 구현 대상 (In Scope)

- 로그인(Google / Apple / Email) → Country List → Country Detail → Prayer Topics → Prayer Timer → 세션 저장 → My Prayer Dashboard
- 195개국 기본 DB + 30개 핵심 국가 상세 콘텐츠
- ko/en 다국어 (UI + 콘텐츠)
- PWA (manifest + service worker)
- 모바일 우선 반응형

### 구현 금지 (Out of Scope — 건드리지 말 것)

- ❌ AI 전부 (DeepSeek, Qwen, GLM, MiniMax, AI 번역, STT)
- ❌ 음성 기도 / 공개 텍스트 기도
- ❌ 후원(Donation)
- ❌ 선교사 계정 / 조직 / 교회 대시보드
- ❌ 실시간 기도 맵 / Prayer Feed
- ❌ 스트릭 / 캘린더 / 캠페인 / 알림
- ❌ Kakao / Naver 로그인

> 범위에 없는 기능을 요청받으면 거절하거나, **아키텍처 문서에 남긴 경계만** 준비하고 구현하지 않는다.

---

## 4. 아키텍처 규칙 (ARCHITECTURE.md 핵심)

1. **Supabase 직접 호출 금지**: `features/`에서 `lib/data-access/`(repository)를 통해서만 데이터 접근.
2. **Server First**: 공개 콘텐츠는 Server Component + SSG/ISR. `"use client"`는 상호작용이 필요한 곳만.
3. **AI 금지**: `src/lib/ai/`는 인터페이스만. provider 구현·호출 금지.
4. **i18n**: UI 문자열은 로케일 파일, DB 콘텐츠는 `*_translations` 테이블 패턴. 라우팅은 로케일 접두어(`/ko`, `/en`) + 국가 ISO 코드 canonical.
5. **폴더 구조**: `app/`(라우트) + `features/`(도메인) + `lib/`(인프라) 분리. 도메인 로직이 인프라를 직접 import하지 않는다.

---

## 5. DB 규칙 (DATABASE_SCHEMA.md 핵심)

- 모든 테이블에 `enable row level security` 필수. 정책 없으면 접근 불가.
- 공개 테이블의 select 정책은 **published 상태(+published_at) 게이트** 필수. draft/archived 비공개.
- `profiles.role` 변경은 트리거로 차단. role 변경은 관리자 전용 경로(service role)로만.
- PK는 `uuid` 기본값 `gen_random_uuid()`. timestamp는 `timestamptz`.
- 번역 콘텐츠: `*_translations` 테이블 분리, `unique (ref_id, locale)`, 라우팅 슬러그는 `unique (locale, slug)`.
- 다국어 조회: `ko → en → 원문` 폴백.
- 스키마 변경은 `supabase/migrations/`에 순번 SQL로 추가. (기존 문서 변경이 아닌 마이그레이션)
- `prayer_sessions`는 불변 로그. update 정책 없음. `user_id`는 서버 설정, `client_id` unique 멱등성.
- 집계는 개별 행을 노출하지 않는 방식(본인 쿼리 / security definer 함수)으로만.

---

## 6. 보안 규칙 (SECURITY.md 핵심)

- **기본 비공개**: 기도 데이터·사용자 콘텐츠는 기본 비공개. 공개는 명시적.
- **위치 일반화**: 정확한 좌표·선교사 신원·연락처 저장/표시 금지. 국가 수준까지.
- **비밀 키**: `service role` 키·AI 키는 서버 환경 변수 전용. `NEXT_PUBLIC_` 금지. service role은 관리자 검증(role 재조회) 후에만.
- **서버 입력 검증**: 클라이언트 입력(예: `duration_seconds`)은 서버에서 Zod 등으로 재검증. `user_id`는 클라이언트 입력 금지.
- **박해 지수 표시**: 출처·기준 연도·업데이트 날짜 필수. Pray for World 자체 판단 표현 금지.
- **PWA 캐시**: 개인 데이터(세션 목록 등)는 캐시하지 않는다. MVP 오프라인은 타이머만(저장은 재시도 UI).
- 릴리즈 전 SECURITY.md §12 체크리스트 통과 필수.

---

## 7. 작업 시작 전 체크리스트

1. [ ] `ARCHITECTURE.md`, `MVP_ROADMAP.md` 읽기 — 무엇을, 어디까지 할지 확인
2. [ ] DB 작업이면 `DATABASE_SCHEMA.md` + `SECURITY.md` 읽기
3. [ ] 범위 확인 — MVP 0.1 Out of Scope가 아닌지
4. [ ] 폴더 구조 확인 — `features/`, `lib/data-access/` 규칙 준수
5. [ ] 기존 코드 패턴 파악 후 작업 시작

---

## 8. 코드 작성 규칙

- TypeScript strict. 타입은 `types/`에 정리.
- shadcn/ui 컴포넌트 재사용. 필요 시 `components/ui/`에 추가.
- 스타일은 Tailwind. 색상은 브랜드 팔레트(Deep Navy `#06121E`, Warm White `#F6F2EA`, Prayer Gold `#E8B65A`) 참고.
- 주석은 코드가 설명하지 못하는 "이유"만.
- 에러 메시지에 PII·스키마 정보 노출 금지.
- 뷰 로직과 데이터 접근 로직 분리 (페이지에서 직접 Supabase 쿼리 금지).

---

## 9. 커밋·PR 규칙

- 커밋 메시지는 동사 원형으로 시작 (예: `feat: add prayer timer`, `fix: enforce session duration validation`).
- PR 시 체크: lint / typecheck / build 통과, SECURITY.md 체크리스트 영향 여부.
- 스키마 변경이 포함되면 `DATABASE_SCHEMA.md`와 마이그레이션 일치 여부 확인.
- **커밋은 명시적으로 요청받을 때만 수행**한다.

---

## 10. 금지 사항 (Hard Rules)

- ❌ MVP 0.1 범위 밖 기능 구현 (위 §3 목록)
- ❌ `src/lib/ai/`의 provider 구현
- ❌ 클라이언트에서 Supabase/AI 키 접근
- ❌ RLS 없이 테이블 생성
- ❌ 공개 쿼리에서 사용자 개인정보·정확한 위치 노출
- ❌ 본 아키텍처 문서 시리즈를 임의로 파괴적으로 변경 (변경은 논의 후)
