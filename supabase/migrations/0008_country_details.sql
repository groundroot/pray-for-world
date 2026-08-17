-- 0008_country_details.sql
-- 국가 상세 정보(정치·문화·사회·경제) + 지리(GeoJSON) 확장
-- 설계 기준: DATABASE_SCHEMA.md, SECURITY.md §6
-- 흐름: 수집(draft, published_at null) → 에디터 검토 → published 전환

-- ============================================================
-- 1. countries 기본 팩트 컬럼 추가
-- ============================================================
alter table public.countries add column if not exists area_km2 numeric;      -- 면적 (km²)
alter table public.countries add column if not exists timezone text;         -- IANA, 예: 'Asia/Seoul'
alter table public.countries add column if not exists currency_code text;    -- ISO 4217, 예: 'USD'
alter table public.countries add column if not exists calling_code text;     -- 예: '+82'
alter table public.countries add column if not exists drive_side text;       -- 'left' | 'right'
alter table public.countries add column if not exists internet_tld text;     -- 예: '.kr'

-- ============================================================
-- 2. country_details (상세 정보, 1:1)
--    공개 게이트: published_at + 부모 국가 published
-- ============================================================
create table public.country_details (
  id                  uuid primary key default gen_random_uuid(),
  country_id          uuid not null unique references public.countries (id) on delete cascade,
  government_type     text,                  -- 정치: 'republic' | 'monarchy' | ... (영문 코드)
  head_of_state       text,                  -- 예: 'President'
  independence        text,                  -- 예: '1948-08-15' (ISO 날짜 또는 텍스트)
  gdp_nominal_usd     numeric,               -- 경제: 명목 GDP (USD)
  gdp_per_capita_usd  numeric,               -- 경제: 1인당 GDP (USD)
  currency_name       text,                  -- 예: 'Korean won'
  official_language   text,                  -- 예: 'Korean'
  literacy_rate       numeric(5,2),          -- 사회: 문해율 (%)
  life_expectancy     numeric(5,1),          -- 사회: 기대수명 (년)
  hdi_rank            integer,               -- 사회: UN HDI 순위
  human_rights_note   text,                  -- 사회: 인권 상황 요약 (에디터 검토 필수)
  source_id           uuid references public.sources (id),
  reference_year      integer,
  published_at        timestamptz,
  verified_at         timestamptz,
  created_at          timestamptz not null default now(),
  updated_at          timestamptz not null default now()
);

-- ============================================================
-- 3. country_detail_translations (다국어 상세 설명)
--    ko → en → 원문 폴백 (기존 패턴)
-- ============================================================
create table public.country_detail_translations (
  id            uuid primary key default gen_random_uuid(),
  detail_id     uuid not null references public.country_details (id) on delete cascade,
  locale        text not null check (locale in ('ko', 'en')),
  political_note text,   -- 정치 상황 설명
  cultural_note  text,   -- 문화 설명
  social_note    text,   -- 사회 설명
  economic_note  text,   -- 경제 설명
  unique (detail_id, locale)
);

-- ============================================================
-- 4. country_geo (국가 경계 GeoJSON, 1:1)
--    국가 경계만 저장 — 개인 위치 아님 (SECURITY.md §1.3)
-- ============================================================
create table public.country_geo (
  id             uuid primary key default gen_random_uuid(),
  country_id     uuid not null unique references public.countries (id) on delete cascade,
  geojson        jsonb not null,            -- GeoJSON Feature (Polygon/MultiPolygon)
  source_id      uuid references public.sources (id),
  reference_year integer,
  published_at   timestamptz,
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now()
);

create index on public.country_details (country_id);
create index on public.country_detail_translations (locale);
create index on public.country_geo (country_id);

-- ============================================================
-- 5. RLS 정책 — 기존 패턴 (게시 게이트 + 부모 국가 published)
--    쓰기 정책 없음 (deny by default, service role만 접근)
-- ============================================================
alter table public.country_details enable row level security;
alter table public.country_detail_translations enable row level security;
alter table public.country_geo enable row level security;

create policy "country_details_select_published" on public.country_details
  for select using (
    published_at is not null and
    exists (select 1 from public.countries c
            where c.id = country_id and c.status = 'published')
  );

create policy "country_detail_translations_select_published" on public.country_detail_translations
  for select using (
    exists (select 1 from public.country_details d
            where d.id = detail_id and d.published_at is not null)
  );

create policy "country_geo_select_published" on public.country_geo
  for select using (
    published_at is not null and
    exists (select 1 from public.countries c
            where c.id = country_id and c.status = 'published')
  );

-- ============================================================
-- 6. updated_at 트리거 (기존 패턴)
-- ============================================================
create trigger country_details_set_updated_at
  before update on public.country_details
  for each row execute function public.set_updated_at();

create trigger country_geo_set_updated_at
  before update on public.country_geo
  for each row execute function public.set_updated_at();
