-- 0001_init.sql
-- Pray for World MVP 0.1 초기 스키마
-- 설계 기준: DATABASE_SCHEMA.md

-- ============================================================
-- 1. 확장 (extensions)
-- ============================================================
create extension if not exists "pgcrypto"; -- gen_random_uuid()

-- ============================================================
-- 2. sources (출처·검증) — 지표 테이블의 FK가 참조하므로 최우선 생성
-- ============================================================
create table public.sources (
  id               uuid primary key default gen_random_uuid(),
  name             text not null,
  organization     text,
  url              text,
  license          text,
  usage_permission text,
  reference_year   integer,
  verified_at      timestamptz,
  created_at       timestamptz not null default now()
);

create table public.source_updates (
  id          uuid primary key default gen_random_uuid(),
  source_id   uuid not null references public.sources (id) on delete cascade,
  note        text,
  captured_at timestamptz,
  created_at  timestamptz not null default now()
);

alter table public.sources enable row level security;
alter table public.source_updates enable row level security;
-- 운영 전용: SELECT/INSERT/UPDATE/DELETE 정책 없음 (deny by default, service role만 접근)

-- ============================================================
-- 3. profiles (사용자 프로필)
-- ============================================================
create table public.profiles (
  id           uuid primary key references auth.users (id) on delete cascade,
  username     text unique,
  display_name text,
  avatar_url   text,
  locale       text not null default 'ko' check (locale in ('ko', 'en')),
  timezone     text,
  role         text not null default 'user' check (role in ('user', 'editor', 'admin')),
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "profiles_select_own" on public.profiles
  for select using (id = auth.uid());

create policy "profiles_update_own" on public.profiles
  for update using (id = auth.uid())
  with check (id = auth.uid());

-- ============================================================
-- 4. countries + country_translations (국가 참조 데이터)
-- ============================================================
create table public.countries (
  id           uuid primary key default gen_random_uuid(),
  code         text not null unique,          -- ISO 3166-1 alpha-2 (KR, US, SD...)
  code3        text,
  numeric_code integer,
  emoji_flag   text,
  capital      text,
  population   bigint,
  region       text,
  subregion    text,
  latitude     numeric,
  longitude    numeric,
  is_priority  boolean not null default false,
  status       text not null default 'draft'
               check (status in ('draft', 'published', 'archived')),
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now()
);

create table public.country_translations (
  id          uuid primary key default gen_random_uuid(),
  country_id  uuid not null references public.countries (id) on delete cascade,
  locale      text not null check (locale in ('ko', 'en')),
  name        text not null,
  slug        text not null,
  description text,
  unique (country_id, locale),
  unique (locale, slug)
);

create index on public.country_translations (locale);
create index on public.country_translations (slug) where slug is not null;

alter table public.countries enable row level security;
alter table public.country_translations enable row level security;

-- published 상태만 공개
create policy "countries_select_published" on public.countries
  for select using (status = 'published');

create policy "country_translations_select_published" on public.country_translations
  for select using (
    exists (select 1 from public.countries c
            where c.id = country_id and c.status = 'published')
  );

-- ============================================================
-- 5. 참조 데이터 — religions, languages
-- ============================================================
create table public.religions (
  id         uuid primary key default gen_random_uuid(),
  code       text not null unique,
  sort_order int not null default 0
);

create table public.languages (
  id          uuid primary key default gen_random_uuid(),
  code        text not null unique,   -- ISO 639-1/2
  native_name text
);

alter table public.religions enable row level security;
alter table public.languages enable row level security;

create policy "religions_select_public" on public.religions
  for select using (true);

create policy "languages_select_public" on public.languages
  for select using (true);

-- ============================================================
-- 6. 국가 연계 — country_religions, country_languages
-- ============================================================
create table public.country_religions (
  id             uuid primary key default gen_random_uuid(),
  country_id     uuid not null references public.countries (id) on delete cascade,
  religion_id    uuid not null references public.religions (id) on delete cascade,
  percentage     numeric(5,2),
  source_id      uuid references public.sources (id),
  reference_year integer,
  published_at   timestamptz,
  unique (country_id, religion_id)
);

create table public.country_languages (
  id          uuid primary key default gen_random_uuid(),
  country_id  uuid not null references public.countries (id) on delete cascade,
  language_id uuid not null references public.languages (id) on delete cascade,
  is_official boolean not null default false,
  unique (country_id, language_id)
);

alter table public.country_religions enable row level security;
alter table public.country_languages enable row level security;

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

-- ============================================================
-- 7. 지표 — mission_status, persecution_status
-- ============================================================
create table public.mission_status (
  id                       uuid primary key default gen_random_uuid(),
  country_id               uuid not null unique references public.countries (id) on delete cascade,
  unreached_people_groups  integer,
  evangelized_percent      numeric(5,2),
  bible_translation_status text check (bible_translation_status in ('none','partial','full','ongoing')),
  missionary_access        text check (missionary_access in ('open','restricted','closed')),
  local_church_situation   text,
  source_id                uuid references public.sources (id),
  reference_year           integer,
  published_at             timestamptz,
  verified_at              timestamptz,
  updated_at               timestamptz not null default now()
);

create table public.persecution_status (
  id                      uuid primary key default gen_random_uuid(),
  country_id              uuid not null unique references public.countries (id) on delete cascade,
  wwl_rank                integer,
  wwl_level               text check (wwl_level in ('extreme','very_high','high','moderate','low')),
  government_restrictions text check (government_restrictions in ('very_high','high','moderate','low','none')),
  social_hostilities      text,
  source_id               uuid references public.sources (id),
  reference_year          integer,
  published_at            timestamptz,
  verified_at             timestamptz,
  updated_at              timestamptz not null default now()
);

alter table public.mission_status enable row level security;
alter table public.persecution_status enable row level security;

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

-- ============================================================
-- 8. prayer_topics + prayer_topic_translations (기도제목)
-- ============================================================
create table public.prayer_topics (
  id         uuid primary key default gen_random_uuid(),
  country_id uuid not null references public.countries (id) on delete cascade,
  category   text not null check (category in
             ('church','mission','persecution','disaster','children','refugees','peace','other')),
  sort_order integer not null default 0,
  status     text not null default 'draft' check (status in ('draft', 'published', 'archived')),
  is_urgent  boolean not null default false,
  created_by uuid references public.profiles (id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.prayer_topic_translations (
  id       uuid primary key default gen_random_uuid(),
  topic_id uuid not null references public.prayer_topics (id) on delete cascade,
  locale   text not null check (locale in ('ko', 'en')),
  title    text not null,
  body     text,
  unique (topic_id, locale)
);

create index on public.prayer_topics (country_id) where status = 'published';
create index on public.prayer_topic_translations (locale);

alter table public.prayer_topics enable row level security;
alter table public.prayer_topic_translations enable row level security;

create policy "prayer_topics_select_published" on public.prayer_topics
  for select using (status = 'published');

create policy "prayer_topic_translations_select_published" on public.prayer_topic_translations
  for select using (
    exists (select 1 from public.prayer_topics t
            where t.id = topic_id and t.status = 'published')
  );

-- ============================================================
-- 9. prayer_sessions (기도 세션 — 불변 로그)
-- ============================================================
create table public.prayer_sessions (
  id               uuid primary key default gen_random_uuid(),
  user_id          uuid not null references auth.users (id) on delete cascade,
  country_id       uuid not null references public.countries (id),
  mode             text not null default 'silent' check (mode in ('silent', 'read')),
  started_at       timestamptz not null,
  ended_at         timestamptz not null,
  duration_seconds integer not null check (duration_seconds between 1 and 86400),
  client_id        text not null,
  created_at       timestamptz not null default now(),
  check (started_at <= ended_at)
);

create index on public.prayer_sessions (user_id, created_at desc);
create index on public.prayer_sessions (country_id, created_at desc);

create unique index prayer_sessions_user_client_uidx
  on public.prayer_sessions (user_id, client_id);

alter table public.prayer_sessions enable row level security;

create policy "sessions_insert_own" on public.prayer_sessions
  for insert with check (user_id = auth.uid());

create policy "sessions_select_own" on public.prayer_sessions
  for select using (user_id = auth.uid());

create policy "sessions_delete_own" on public.prayer_sessions
  for delete using (user_id = auth.uid());

-- update 정책 없음 (불변 로그)

-- ============================================================
-- 10. 트리거·함수
-- ============================================================

-- updated_at 자동 갱신
create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

create trigger profiles_set_updated_at
  before update on public.profiles
  for each row execute function public.set_updated_at();

create trigger countries_set_updated_at
  before update on public.countries
  for each row execute function public.set_updated_at();

create trigger mission_status_set_updated_at
  before update on public.mission_status
  for each row execute function public.set_updated_at();

create trigger persecution_status_set_updated_at
  before update on public.persecution_status
  for each row execute function public.set_updated_at();

create trigger prayer_topics_set_updated_at
  before update on public.prayer_topics
  for each row execute function public.set_updated_at();

-- auth.users → profiles 자동 생성
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, locale)
  values (new.id, 'ko')
  on conflict (id) do nothing;
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- role 변경 차단 (권한 상승 방지, 호출자 권한)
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
