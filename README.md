# Pray for World

> **Every Nation. Every Language. Every Day. Pray for World.**

전 세계 그리스도인이 국가·민족을 위해 함께 기도하는 글로벌 기도 네트워크 플랫폼.

## 핵심 경험

**세계 현황 → 기도제목 발견 → 기도 → 기록 → 공유 → 지속적인 중보기도**

MVP 0.1: 개인 기도 추적 (로그인 → 국가 목록 → 국가 상세 → 기도 → 세션 저장 → 대시보드)

## 기술 스택

- **Next.js 16** (App Router) + TypeScript (strict)
- **Tailwind CSS v4** + shadcn/ui
- **Supabase** (PostgreSQL + RLS, Auth, Storage)
- **PWA** (manifest + service worker)
- 배포: **Vercel**

## 문서

| 문서 | 내용 |
|---|---|
| `ARCHITECTURE.md` | 시스템 아키텍처 |
| `DATABASE_SCHEMA.md` | DB 스키마·RLS·마이그레이션 |
| `SECURITY.md` | 보안 원칙·체크리스트 |
| `AI_ARCHITECTURE.md` | AI provider abstraction |
| `MVP_ROADMAP.md` | MVP 0.1 범위·로드맵 |

## 시작하기

```bash
npm install
npm run dev
```

환경 변수는 `.env.example` 참고 (`.env.local`에 설정).

## DB 마이그레이션

```bash
supabase login
supabase link --project-ref <project-ref>
supabase db push
```

마이그레이션은 `supabase/migrations/`에 순번 SQL로 관리된다.

## 스크립트

```bash
npm run dev      # 개발 서버
npm run build    # 프로덕션 빌드
npm run lint     # ESLint
npm run typecheck # TypeScript 타입 검사
npm run verify:phase5 # Phase 5 출시 준비 정적 점검
npm run start    # 프로덕션 서버
```
