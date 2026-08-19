-- 0016_emergency_events.sql
-- 긴급 기도 이벤트 테이블 + 데모 시드
-- 재난·테러·전쟁·박해 등 특별 상황을 대시보드에 긴급 기도로 표시
-- 활성 긴급: published_at is not null AND ended_at is null (RLS가 강제)

create table public.emergency_events (
  id           uuid primary key default gen_random_uuid(),
  country_code text not null references public.countries (code), -- ISO 3166-1 alpha-2
  type         text not null check (type in ('disaster','terrorism','war','persecution','other')),
  title        text not null,
  description  text,
  severity     text not null default 'high' check (severity in ('critical','high','moderate')),
  started_at   timestamptz not null default now(),
  ended_at     timestamptz,
  source_id    uuid references public.sources (id),
  published_at timestamptz,
  created_at   timestamptz not null default now()
);

create index if not exists emergency_events_active_idx
  on public.emergency_events (ended_at)
  where ended_at is null;

create index if not exists emergency_events_country_code_idx
  on public.emergency_events (country_code);

alter table public.emergency_events enable row level security;

-- 활성 긴급만 공개 (개인정보 없음, SECURITY.md §7)
create policy "emergency_events_select_published" on public.emergency_events
  for select using (
    published_at is not null
    and ended_at is null
    and exists (
      select 1
      from public.countries c
      where c.code = emergency_events.country_code
        and c.status = 'published'
    )
  );

-- 데모 긴급 이벤트 시드 (출처: GDACS / Open Doors — SECURITY.md §6)
insert into public.sources (name, organization, url, reference_year, verified_at)
values
  ('GDACS', 'GDACS', 'https://www.gdacs.org', 2026, now()),
  ('Open Doors', 'Open Doors', 'https://www.opendoors.org', 2026, now())
on conflict (name) do nothing;

insert into public.emergency_events
  (country_code, type, title, description, severity, started_at, source_id, published_at)
values
  ('KP', 'war', '북한 긴장 고조', '군사적 긴장이 높아지고 있습니다. 평화를 위해 기도해주세요.', 'critical', now() - interval '2 hours',
    (select id from public.sources where name = 'Open Doors'), now()),
  ('SD', 'disaster', '수단 대규모 홍수', '기록적인 홍수로 수만 명이 피해를 입었습니다.', 'critical', now() - interval '6 hours',
    (select id from public.sources where name = 'GDACS'), now()),
  ('SY', 'war', '시리아 분쟁 지속', '오랜 분쟁으로 민간인 피해가 계속되고 있습니다.', 'high', now() - interval '1 day',
    (select id from public.sources where name = 'Open Doors'), now()),
  ('YE', 'disaster', '예멘 기근 위기', '식량난이 심각해지고 있습니다.', 'high', now() - interval '1 day',
    (select id from public.sources where name = 'GDACS'), now()),
  ('AF', 'terrorism', '아프가니스탄 테러 위협', '민간인을 향한 테러 위협이 높아지고 있습니다.', 'critical', now() - interval '3 hours',
    (select id from public.sources where name = 'Open Doors'), now());
