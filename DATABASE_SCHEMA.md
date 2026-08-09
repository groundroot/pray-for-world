# Pray for World — Database Schema

> **Every Nation. Every Language. Every Day. Pray for World.**

MVP 0.1용 PostgreSQL 스키마 설계. Supabase에서 운영하며 모든 테이블에 RLS(Row Level Security)를 적용한다.
다국어·보안·확장성을 고려해 **이후 기능(음성/텍스트 기도, AI 번역, 선교 네트워크, 교회 대시보드)이 스키마 변경 없이 추가될 수 있게** 설계한다.

---

## 1. 설계 원칙

1. **RLS 기본 적용**: 모든 테이블에 RLS 활성. 명시적인 정책이 없으면 접근 불가(deny by default).
2. **Multilingual**: 번역 콘텐츠는 `*_translations` 패턴. 원문 테이블 + 로케일별 번역 테이블 분리.
3. **시각적 정규화**: `countries`, `languages`, `religions`, `people_groups` 등 참조 데이터는 정규화.
4. **개인정보 최소화**: 위치는 국가 수준까지. 정확한 좌표·선교사 신원·연락처는 스키마에 두지 않는다(MVP 기준).
5. **Soft Delete 우선**: 기도 세션·사용자 데이터는 `deleted_at`으로 처리(개인정보 삭제 요청 대응).
6. **UUID PK**: 모든 PK는 `uuid`, 기본값 `gen_random_uuid()`.
7. **Timestamp**: `created_at`(default now()), `updated_at`(트리거 갱신), soft delete용 `deleted_at`.
8. **타임존**: `timestamptz` 사용. 표시는 클라이언트 로케일에서.

---

## 2. 전체 테이블 지도

```text
[MVP 0.1 사용]
profiles
countries
country_translations
religions, country_religions        (국가별 종교 구성)
mission_status, persecution_status  (국가별 선교·박해 지표)
languages, country_languages        (국가별 언어)
prayer_topics
prayer_topic_translations
prayer_sessions
sources, source_updates             (콘텐츠 출처·검증, 운영 전용)

[향후 추가(스키마 변경 최소화)]
prayer_entries        (텍스트/음성 기도 내용, 공개 범위)
prayer_audio          (음성 파일 메타, Storage 경로)
organizations, churches, missionaries
campaigns, campaign_days
donations
moderation_logs
translation_jobs      (AI 번역 작업 추적)
```

---

## 3. 다국어 콘텐츠 패턴 (`*_translations`)

번역이 필요한 콘텐츠는 원문 테이블과 번역 테이블을 분리한다.

```text
countries                country_translations
├── id (uuid, PK)        ├── id (uuid, PK)
├── code (text, UK)      ├── country_id (FK → countries.id)
├── ... (비언어 데이터)    ├── locale (text, e.g. 'ko', 'en')
└──                     ├── name
                        ├── slug (로케일별 슬러그, 선택)
                        ├── description
                        └── UNIQUE (country_id, locale)
```

### 조회 전략 (fallback)

```sql
SELECT c.*, COALESCE(ct.name, ct_en.name, c.name) AS name
FROM countries c
LEFT JOIN country_translations ct     ON ct.country_id = c.id AND ct.locale = $locale
LEFT JOIN country_translations ct_en  ON ct_en.country_id = c.id AND ct_en.locale = 'en'
WHERE c.code = $code;
```

- 번역이 없으면 `en` → 원문 순으로 폴백한다.
- 동일 패턴이 `prayer_topics` 등 모든 번역 콘텐츠에 적용된다.

---

## 4. 테이블 상세 (MVP 0.1)

### 4.1 `profiles` — 사용자 프로필

`auth.users` 생성 시 trigger로 자동 생성.

```sql
create table public.profiles (
  id            uuid primary key references auth.users (id) on delete cascade,
  username      text unique,                       -- nullable
  display_name  text,
  avatar_url    text,
  locale        text not null default 'ko',        -- UI 언어
  timezone      text,                              -- IANA tz, 타이머·날짜 표시용
  role          text not null default 'user'
                check (role in ('user', 'editor', 'admin')),
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now()
);

-- 보안/개인정보
alter table public.profiles enable row level security;

-- 본인만 자신의 프로필 읽기/수정 (읽기는 공개 필드 한정)
create policy "profiles_select_own" on public.profiles
  for select using (id = auth.uid());

create policy "profiles_update_own" on public.profiles
  for update using (id = auth.uid())
  with check (id = auth.uid());

-- trigger: auth.users → profiles 자동 생성
-- trigger: updated_at 갱신
-- trigger: role 변경 차단 (아래 보안 함수)
```

#### 역할(role) 권한 상승 방지

`role`은 관리자 권한의 근거이므로 **사용자가 자신의 role을 변경할 수 없어야** 한다.
`profiles_update_own` 정책은 본인 행에 대한 update를 허용하지만, role 변경은 트리거로 거부한다.

```sql
-- role 변경을 차단하는 보안 함수 (security definer 아님, 호출자 권한)
create or replace function public.prevent_role_change()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  if new.role is distinct from old.role then
    raise exception 'role 변경은 관리자 전용입니다';
  end if;
  return new;
end;
$$;

create trigger profiles_prevent_role_change
  before update on public.profiles
  for each row execute function public.prevent_role_change();
```

- role 변경은 **관리자 전용 경로**(서버의 `service role` + 관리자 세션 검증)에서만 수행한다.
- 앱 레벨 권한 판단은 RLS가 아닌 **서버 코드**(관리자 API)에서 하되, 클라이언트가 role을 위조할 수 없도록 위 트리거가 DB 경계에서 강제한다.

### 4.2 `countries` — 국가 참조 데이터

비언어적 데이터만 보관. 이름·설명 등 번역 가능한 필드는 `country_translations`.

```sql
create table public.countries (
  id               uuid primary key default gen_random_uuid(),
  code             text not null unique,          -- ISO 3166-1 alpha-2 (KR, US, SD...)
  code3            text,                          -- alpha-3
  numeric_code     integer,                       -- UN M49
  emoji_flag       text,                          -- 국기 이모지
  capital          text,                          -- 폴백용(로케일 무관 단일 값, 번역 필요 시 translations로)
  population       bigint,
  region           text,                          -- 아시아, 아프리카 등 (참조는 regions 테이블로 정규화 가능)
  subregion        text,
  latitude         numeric,                       -- 국가 중심점(개인 위치 아님)
  longitude        numeric,
  is_priority      boolean not null default false, -- 초기 30개 심층 국가 마킹
  status           text not null default 'draft'
                   check (status in ('draft', 'published', 'archived')),
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now()
);

create table public.country_translations (
  id            uuid primary key default gen_random_uuid(),
  country_id    uuid not null references public.countries (id) on delete cascade,
  locale        text not null,                    -- 'ko', 'en', ...
  name          text not null,                    -- '수단', 'Sudan'
  slug          text not null,                    -- 로케일별 슬러그 (라우팅용)
  description   text,                             -- 국가 소개
  unique (country_id, locale),
  unique (locale, slug)                           -- 라우팅용: 로케일 내 슬러그 고유
);

create index on public.country_translations (locale);
create index on public.country_translations (slug) where slug is not null;
```

> **라우팅 결정**: `/world/[slug]`의 `slug`는 **ISO 3166-1 alpha-2 `countries.code`**(canonical identifier)를 사용한다. `country_translations.slug`는 로케일별 표시용 슬러그로 보조 용도(SEO)이며, canonical 조회는 `countries.code`로 한다. → ARCHITECTURE.md §8, MVP_ROADMAP.md §4 참고.

#### RLS

- 국가 데이터는 공개 리소스이나, **`published` 상태만** anon/authenticated 조회를 허용한다. (`draft`/`archived`는 서비스 전용)
- `insert/update/delete`는 `service role`(관리자) 전용.

```sql
alter table public.countries enable row level security;
alter table public.country_translations enable row level security;

create policy "countries_select_published" on public.countries
  for select using (status = 'published');

create policy "country_translations_select_published" on public.country_translations
  for select using (
    exists (select 1 from public.countries c
            where c.id = country_id and c.status = 'published')
  );
```

### 4.3 참조 데이터 — `religions`, `languages`, `country_religions`, `country_languages`

```sql
create table public.religions (
  id   uuid primary key default gen_random_uuid(),
  code text not null unique,     -- 'christianity','islam','hinduism','buddhism','traditional','non_religious','other'
  sort_order int not null default 0
);

create table public.country_religions (
  id          uuid primary key default gen_random_uuid(),
  country_id  uuid not null references public.countries (id) on delete cascade,
  religion_id uuid not null references public.religions (id) on delete cascade,
  percentage  numeric(5,2),      -- 0~100
  source_id   uuid references public.sources (id),   -- 향후 출처 연결
  reference_year integer,        -- 데이터 기준 연도 (출처 메타데이터)
  published_at timestamptz,      -- 검증 완료(공개) 시각
  unique (country_id, religion_id)
);

create table public.languages (
  id       uuid primary key default gen_random_uuid(),
  code     text not null unique,      -- ISO 639-1/2
  native_name text
);

create table public.country_languages (
  id          uuid primary key default gen_random_uuid(),
  country_id  uuid not null references public.countries (id) on delete cascade,
  language_id uuid not null references public.languages (id) on delete cascade,
  is_official boolean not null default false,
  unique (country_id, language_id)
);
```

- `religions.name`, `languages.name`도 다국어가 필요하면 `*_translations` 패턴 적용.
- `country_religions.percentage` 등 수치 데이터는 **출처와 함께** 관리(§8 Sources 참고).

#### RLS

참조 데이터도 **deny by default** 원칙을 유지한다. 공개 조회는 `countries.status = 'published'`와 연계한다.

```sql
alter table public.religions enable row level security;
alter table public.languages enable row level security;
alter table public.country_religions enable row level security;
alter table public.country_languages enable row level security;

-- 참조 테이블(religions, languages): 명시적 SELECT 정책 필요
create policy "religions_select_public" on public.religions
  for select using (true);

create policy "languages_select_public" on public.languages
  for select using (true);

-- 국가 연계 데이터: published 국가 + 검증 완료(published_at) 행만 공개
create policy "country_religions_select_published" on public.country_religions
  for select using (
    published_at is not null and
    exists (select 1 from public.countries c
            where c.id = country_id and c.status = 'published')
  );

create policy "country_languages_select_published" on public.country_languages
  for select using (
    exists (select 1 from public.countries c
            where c.id = country_id and c.status = 'published')
  );
```

- insert/update/delete 정책은 만들지 않는다(정책 없음 = deny, `service role`만 접근).

### 4.4 `mission_status`, `persecution_status` — 국가별 지표

```sql
create table public.mission_status (
  id          uuid primary key default gen_random_uuid(),
  country_id  uuid not null unique references public.countries (id) on delete cascade,
  unreached_people_groups integer,
  evangelized_percent      numeric(5,2),
  bible_translation_status text,        -- 'none','partial','full','ongoing'
  missionary_access        text,        -- 'open','restricted','closed'
  local_church_situation   text,
  source_id    uuid references public.sources (id),
  reference_year integer,               -- 데이터 기준 연도 (예: 2024)
  published_at timestamptz,             -- 공개(검증 완료) 시각
  verified_at  timestamptz,
  updated_at   timestamptz not null default now()
);

create table public.persecution_status (
  id           uuid primary key default gen_random_uuid(),
  country_id   uuid not null unique references public.countries (id) on delete cascade,
  wwl_rank         integer,             -- Open Doors World Watch List 순위
  wwl_level        text,                -- 'extreme','very_high','high','moderate','low'
  government_restrictions text,         -- 'very_high','high','moderate','low','none'
  social_hostilities     text,
  source_id      uuid references public.sources (id),
  reference_year integer,               -- 데이터 기준 연도 (예: 2026)
  published_at   timestamptz,           -- 공개(검증 완료) 시각
  verified_at    timestamptz,
  updated_at     timestamptz not null default now()
);
```

- **표시 원칙**: 박해 지수는 반드시 출처·기준 연도(`reference_year`)·업데이트 날짜와 함께 표시. Pray for World 자체 판단처럼 보이지 않게 한다. → SECURITY.md §6, §8.
- **검증 게이트**: `published_at`이 있어야 공개 노출 가능(에디터 검토 완료를 의미). `draft` 성격의 행은 비공개.
- 데이터 운영은 `Source → AI 분류 → Editor Review → Publish` 파이프라인(계획서 §32)을 전제로, DB에는 검증 완료 데이터만 저장한다.

#### RLS

```sql
alter table public.mission_status enable row level security;
alter table public.persecution_status enable row level security;

-- published 국가 + 검증 완료(published_at 존재) 행만 공개
create policy "mission_status_select_published" on public.mission_status
  for select using (
    published_at is not null and
    exists (select 1 from public.countries c
            where c.id = country_id and c.status = 'published')
  );

create policy "persecution_status_select_published" on public.persecution_status
  for select using (
    published_at is not null and
    exists (select 1 from public.countries c
            where c.id = country_id and c.status = 'published')
  );
```

- insert/update/delete 정책은 만들지 않는다(deny, `service role`만 접근).

### 4.5 `prayer_topics` — 기도제목 (공개 콘텐츠)

```sql
create table public.prayer_topics (
  id           uuid primary key default gen_random_uuid(),
  country_id   uuid not null references public.countries (id) on delete cascade,
  category     text not null check (category in
               ('church','mission','persecution','disaster','children','refugees','peace','other')),
  sort_order   integer not null default 0,
  status       text not null default 'draft'
               check (status in ('draft', 'published', 'archived')),
  is_urgent    boolean not null default false,   -- 🔥 Urgent Prayer
  created_by   uuid references public.profiles (id),  -- 콘텐츠 작성자(편집자)
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now()
);

create table public.prayer_topic_translations (
  id          uuid primary key default gen_random_uuid(),
  topic_id    uuid not null references public.prayer_topics (id) on delete cascade,
  locale      text not null,
  title       text not null,
  body        text,                    -- 기도문 본문
  unique (topic_id, locale)
);

create index on public.prayer_topics (country_id) where status = 'published';
create index on public.prayer_topic_translations (locale);
```

#### RLS

```sql
alter table public.prayer_topics enable row level security;
alter table public.prayer_topic_translations enable row level security;

-- 공개: published 상태만 조회
create policy "prayer_topics_select_published" on public.prayer_topics
  for select using (status = 'published');

create policy "prayer_topic_translations_select_published" on public.prayer_topic_translations
  for select using (
    exists (select 1 from public.prayer_topics t
            where t.id = topic_id and t.status = 'published')
  );
```

- 작성/수정은 편집자/관리자(서버, `service role`) 전용.

### 4.6 `prayer_sessions` — 기도 세션 (MVP 핵심)

사용자의 1회 기도 행위를 기록한다.

```sql
create table public.prayer_sessions (
  id           uuid primary key default gen_random_uuid(),
  user_id      uuid not null references auth.users (id) on delete cascade,
  country_id   uuid not null references public.countries (id),
  mode         text not null default 'silent'
               check (mode in ('silent', 'read')),   -- 'my'는 텍스트/음성 기능과 함께 후속 버전
  started_at   timestamptz not null,
  ended_at     timestamptz not null,
  duration_seconds integer not null check (duration_seconds between 1 and 86400),
  client_id    text not null,                        -- 오프라인 중복 방지용(클라이언트 생성 UUID)
  created_at   timestamptz not null default now(),
  check (started_at <= ended_at)
);

create index on public.prayer_sessions (user_id, created_at desc);
create index on public.prayer_sessions (country_id, created_at desc);

-- 멱등성: 같은 (user_id, client_id) 중복 INSERT 방지
create unique index prayer_sessions_user_client_uidx
  on public.prayer_sessions (user_id, client_id);

-- 트리거: updated_at 미사용(불변 로그 성격)
```

#### RLS

```sql
alter table public.prayer_sessions enable row level security;

-- 본인만 생성/조회/삭제
create policy "sessions_insert_own" on public.prayer_sessions
  for insert with check (user_id = auth.uid());

create policy "sessions_select_own" on public.prayer_sessions
  for select using (user_id = auth.uid());

create policy "sessions_delete_own" on public.prayer_sessions
  for delete using (user_id = auth.uid());

-- update는 원칙적으로 없음(기도 로그 불변)
```

#### 입력 검증 (서버 필수)

- **`user_id`는 클라이언트 입력을 신뢰하지 않는다.** 서버가 인증 세션(`auth.getUser()`)에서 설정한다. RLS `with check (user_id = auth.uid())`가 DB에서도 강제.
- `client_id`: 클라이언트가 생성한 UUID. **not null**이며 `unique (user_id, client_id)`로 재시도 시 중복 INSERT를 방지한다(`on conflict do nothing`).
- `duration_seconds`: 서버에서 정수·1~86400 범위 검증. **`started_at`/`ended_at` 간 차이와 일치 여부도 서버에서 검증**(허용 오차 내).
- `country_id`: 존재하는 published 국가인지 서버에서 확인.
- `mode`: `silent`/`read`만 허용.
- 세션 로그는 **update 불가 원칙** 유지(RLS에 update 정책 없음).

#### 멱등성 (idempotency)

- 클라이언트가 `client_id`(UUID)를 생성해 전송.
- `unique (user_id, client_id)` + `on conflict do nothing`으로 재시도/오프라인 큐에서 중복 INSERT 방지.
- 저장 성공/실패 판별은 서버 응답으로 수행.

---

## 5. 집계 쿼리 — 개인 대시보드

개인 대시보드는 "본인 세션만" 집계하므로 RLS-safe한 쿼리로 충분하다.

**집계 기준**: 사용자 `profiles.timezone` 기준으로 기도일(prayer day)을 계산한다.
`created_at`을 사용자의 로컬 날짜로 변환한 뒤 일 단위로 집계한다. (`ended_at`은 세션 종료 시각이므로 기록·검증에 사용하고, **집계 기준은 `created_at`** 으로 통일)

```sql
-- 기도일 수 (사용자 timezone 기준)
select count(distinct (created_at at time zone $tz)::date)
from prayer_sessions
where user_id = $uid
  and created_at at time zone $tz >= (now() at time zone $tz)::date - interval '6 days'; -- 7일 창 예시

-- 기도한 국가 수
select count(distinct country_id) from prayer_sessions where user_id = $uid;

-- 총 기도 시간(초)
select coalesce(sum(duration_seconds), 0) from prayer_sessions where user_id = $uid;

-- 세션 수 / 최근 7일 세션 (created_at 기준)
select count(*) from prayer_sessions
where user_id = $uid
  and created_at >= now() - interval '7 days';
```

- `$tz`는 `profiles.timezone`(IANA tz, 예: `Asia/Seoul`)에서 가져온다. 없는 경우 UTC(`'utc'`)로 폴백.
- **정렬·페이지네이션은 `created_at`(서버 시각)** 기준으로 유지. 표시 날짜만 로케일/타임존으로 변환한다.
- 앱은 repository(server-side)를 통해 본인 쿼리를 수행한다.
- **전역 집계**(“오늘 N명이 기도 중”)는 MVP 범위 밖. 도입 시에는 개별 행을 노출하지 않는 `security definer` 함수 또는 전용 집계 뷰로 설계한다(SECURITY.md §7 참고).

---

## 6. RLS 정책 요약표

| 테이블 | Select | Insert | Update | Delete |
|---|---|---|---|---|
| profiles | 본인 | (트리거 생성) | 본인 (role 변경은 트리거로 차단) | 서비스 전용 |
| countries | **published만** | 서비스 전용 | 서비스 전용 | 서비스 전용 |
| country_translations | **published 국가만** | 서비스 전용 | 서비스 전용 | 서비스 전용 |
| religions, languages | 공개 | 서비스 전용 | 서비스 전용 | 서비스 전용 |
| country_religions, country_languages | **published 국가 + published_at만** | 서비스 전용 | 서비스 전용 | 서비스 전용 |
| mission_status, persecution_status | **published 국가 + published_at만** | 서비스 전용 | 서비스 전용 | 서비스 전용 |
| prayer_topics | published만 | 서비스 전용 | 서비스 전용 | 서비스 전용 |
| prayer_topic_translations | published만 | 서비스 전용 | 서비스 전용 | 서비스 전용 |
| prayer_sessions | 본인 | 본인 (user_id는 서버 설정, client_id unique) | 없음 | 본인 |
| sources (운영) | 서비스 전용 | 서비스 전용 | 서비스 전용 | 서비스 전용 |

- **서비스 전용** = RLS 정책 없음(deny) + `service role` 키로만 접근.
- **중요**: 모든 테이블에 `alter table ... enable row level security`를 적용하지 않으면 anon 접근이 열린다. 마이그레이션에서 빠뜨리지 말 것.
- `sources`는 운영(콘텐츠 검증)용 참조 테이블이므로 MVP에서도 `service role` 전용으로 둔다(공개 노출 안 함).

---

## 7. 스키마 확장 설계 (향후 기능, 변경 최소화)

### 7.1 텍스트·음성 기도 (`prayer_entries`, `prayer_audio`)

```sql
create table public.prayer_entries (
  id            uuid primary key default gen_random_uuid(),
  session_id    uuid references public.prayer_sessions (id) on delete cascade,
  user_id       uuid not null references auth.users (id) on delete cascade,
  country_id    uuid not null references public.countries (id),
  entry_type    text not null check (entry_type in ('text', 'voice')),
  body          text,                     -- 텍스트 기도문 / STT 결과
  body_translations jsonb,                -- 향후: 번역문 저장(또는 별도 테이블)
  visibility    text not null default 'private'
                check (visibility in ('private', 'anonymous', 'community', 'public')),
  is_ai_translated boolean not null default false,
  moderation_status text not null default 'pending'
                check (moderation_status in ('pending','approved','rejected')),
  created_at    timestamptz not null default now()
);

create table public.prayer_audio (
  id         uuid primary key default gen_random_uuid(),
  entry_id   uuid not null references public.prayer_entries (id) on delete cascade,
  storage_path text not null,             -- Supabase Storage 경로 (public은 금지)
  mime_type  text,
  duration_ms integer,
  stt_status text not null default 'none' check (stt_status in ('none','processing','done','failed'))
);
```

- 기본값 `private`, 공개는 명시적 선택 + moderation 후.
- Storage bucket은 **private** 기본, 서명된 URL로만 접근(SECURITY.md §4).

### 7.2 선교·교회 네트워크

- `profiles`에 `mission_partner` 역할 추가(또는 별도 `missionary_profiles`).
- `organizations`, `churches`, `missionaries` 테이블은 기도제목 등록·검증 흐름과 연결.
- 세부는 해당 기능 설계 시 확정하되, `source_id`/`verified_at` 패턴을 미리 표준화.

### 7.3 캠페인 / 기도 리마인더 / 스트릭

- `campaigns`, `campaign_days` (국가 일정 매핑).
- 스트릭은 `prayer_sessions` 집계로 계산(별도 저장 불필요).

### 7.4 Donation

- 결제는 외부 제공자(Stripe 등), DB에는 `donations`(금액, 상태, 주기)만 기록.
- provider별 `payment_provider` 필드로 전환 대비.

---

## 8. Sources 시스템 (출처·검증)

계획서 §32–§34에 따라 모든 외부 정보는 출처를 연결한다.

> **`sources`는 MVP 마이그레이션에 포함한다.** `country_religions`, `mission_status`, `persecution_status`의 `source_id` FK가 이를 참조하므로, FK 생성보다 먼저 `sources`가 정의되어야 한다. (마이그레이션 순서: `sources` → 지표 테이블)

```sql
create table public.sources (
  id              uuid primary key default gen_random_uuid(),
  name            text not null,
  organization    text,
  url             text,
  license         text,
  usage_permission text,
  reference_year  integer,          -- 데이터 기준 연도 (지표 테이블과 동일 규칙)
  verified_at     timestamptz,
  created_at      timestamptz not null default now()
);

create table public.source_updates (
  id         uuid primary key default gen_random_uuid(),
  source_id  uuid not null references public.sources (id) on delete cascade,
  note       text,
  captured_at timestamptz,
  created_at timestamptz not null default now()
);

-- RLS: 운영 전용 (공개 조회 없음)
alter table public.sources enable row level security;
alter table public.source_updates enable row level security;
```

- `mission_status`, `persecution_status`, `country_religions` 등 수치·주장 데이터는 `source_id` 필수 권장.
- **출처 메타데이터 강제**: 지표 테이블(`country_religions`, `mission_status`, `persecution_status`)은 `source_id` + `reference_year` + `published_at`을 보유. 공개 노출은 `published_at`이 있어야 하므로, **출처·기준 연도·검증일이 없는 데이터는 공개될 수 없다**.
- **외부 데이터 사용 전** Joshua Project, Open Doors 등 API/이용약관 확인 필요(계획서 §33).

### 참고 데이터 소스 웹사이트 (운영 참고)

데이터 수집·검증 시 활용 가능한 공개 출처 목록. **사용 전 반드시 각 사이트의 이용약관·라이선스·API 정책 확인** 필요.

#### 국가 기본정보 (195개국 시드용)

| 사이트 | 용도 |
|---|---|
| UN M49 (unstats.un.org) | 국가 코드·지역/하위지역 분류 표준 |
| ISO 3166 (iso.org) | 국가 코드 표준 |
| World Bank Data (data.worldbank.org) | 인구·경제 지표 |
| GeoNames (geonames.org) | 수도·좌표(국가 중심점) |
| Wikipedia (en.wikipedia.org) | 국가 개요·수도·인구 크로스체크 |
| CLDR (unicode.org/cldr) | 로케일별 국가명 번역(ko/en) |

#### 종교·선교 데이터

| 사이트 | 용도 |
|---|---|
| Joshua Project (joshuaproject.net) | 미전도 종족·민족·종교 통계 |
| Operation World (operationworld.org) | 국가별 기도·선교 현황 |
| Pew Research Center (pewresearch.org) | 종교 인구 통계·전망 |
| World Christian Database (worldchristiandatabase.org) | 기독교 인구·교단 통계 |
| The ARDA (thearda.com) | 종교 데이터 아카이브 |
| GAM — Global Alliance for Mission | 선교 접근성 지표 |

#### 박해·종교 자유

| 사이트 | 용도 |
|---|---|
| Open Doors (opendoors.org) | World Watch List 박해 지수 |
| Release International (releaseinternational.org) | 박해 뉴스·보고서 |
| Voice of the Martyrs (persecution.com) | 박해 사례·기도 |
| US Commission on Intl. Religious Freedom (uscirf.gov) | 정부 차원 종교 자유 보고서 |
| Aid to the Church in Need (acninternational.org) | 박해 지원·보고서 |
| CSW — Christian Solidarity Worldwide (csw.org.uk) | 종교 자유 옹호 보고서 |

#### 위기·인도적 정보 (향후 Tier 1)

| 사이트 | 용도 |
|---|---|
| ReliefWeb (reliefweb.int) | 위기·재난 보고서 집계 |
| OCHA / UNOCHA (unocha.org) | 인도적 위기 현황 |
| UNHCR (unhcr.org) | 난민·실향민 통계 |
| WHO (who.int) | 보건 위기 |
| FEWS NET (fews.net) | 식량 불안정 경고 |
| ACLED (acleddata.com) | 분쟁 사건 데이터 |

#### 성경 번역 현황

| 사이트 | 용도 |
|---|---|
| Wycliffe / SIL (wycliffe.org, sil.org) | 성경 번역 진행 현황 |
| United Bible Societies (unitedbiblesocieties.org) | 번역 프로젝트 통계 |
| Ethnologue (ethnologue.com) | 언어 데이터 (일부 유료) |

> **운영 규칙**: 목록은 참고용이며, 실제 수집은 크롤링 파이프라인 도입(V2+) 시점에 각 사이트의 robots.txt·이용약관·API 키 정책을 재확인 후 진행한다. MVP 0.1은 수동 시드로 운영한다.

---

## 9. 트리거·함수 목록

| 항목 | 내용 |
|---|---|
| `handle_new_user` | `auth.users` INSERT → `profiles` 자동 생성 (`locale` 기본값 설정) |
| `set_updated_at` | `updated_at` 컬럼 갱신 (profiles, countries 등) |
| `prevent_role_change` | `profiles` UPDATE 시 `role` 변경 차단 (본인 update 정책 보완) |
| `set_published_at` | (선택) `status='published'` 시 게시 시각 기록 |

- 모든 함수는 `security definer`가 필요한 경우에만 사용하고, `search_path` 고정 등 권한 최소화.
- 집계 함수는 RLS-safe하게(본인 데이터 한정) 작성.
- `prevent_role_change`는 `security definer`가 아니라 호출자 권한으로 동작(권한 상승 경로 차단).

---

## 10. 마이그레이션 전략

- `supabase/migrations/`에 순번 SQL 파일로 관리 (`0001_init.sql`, `0002_...`).
- **권장 순서**: `sources` → `countries`/`country_translations` → 참조 테이블(religions, languages) → `country_religions`/`country_languages` → `mission_status`/`persecution_status` → `prayer_topics` → `prayer_sessions` → 트리거·함수 → RLS 정책.
- CI에서 스테이징 마이그레이션 적용 → 프로덕션 승격.
- **롤백 전략**: 마이그레이션은 추가 중심(ADD COLUMN 등). 파괴적 변경은 신중히.
- 스키마 변경 시 기존 데이터 백업 후 적용.

---

## 11. MVP 0.1 대상 테이블 최종 목록

| 테이블 | 용도 |
|---|---|
| `profiles` | 사용자 프로필/로케일/역할 |
| `countries` | 국가 참조(195개) |
| `country_translations` | 국가명·소개 번역 (ko/en) |
| `religions` | 종교 분류 참조 |
| `country_religions` | 국가별 종교 구성(%) |
| `languages` | 언어 참조 |
| `country_languages` | 국가별 언어 |
| `mission_status` | 국가별 선교 지표 |
| `persecution_status` | 국가별 박해 지표 |
| `prayer_topics` | 기도제목 |
| `prayer_topic_translations` | 기도제목 번역 |
| `prayer_sessions` | 개인 기도 기록 |
| `sources` | (콘텐츠 운영용, 소량) |

이 스키마를 기준으로 이후 기능(entries, audio, missionaries, campaigns, donations)은 별도 마이그레이션으로 추가된다.
