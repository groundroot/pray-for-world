-- 0010_prayer_events.sql
-- 익명 기도 이벤트 테이블 — 실시간 prayer wire용 (공개 집계)
-- 설계 기준: SECURITY.md §7 (개별 사용자 행 노출 금지, 집계 결과만 전송)
-- prayer_sessions 원본(사용자 연결 가능)은 절대 Realtime/공개 쿼리에 노출하지 않는다.

-- ============================================================
-- 1. prayer_events — 익명 이벤트 (user_id 없음, 국가 코드만)
-- ============================================================
create table public.prayer_events (
  id               uuid primary key default gen_random_uuid(),
  country_code     text not null,                     -- ISO 3166-1 alpha-2 (익명)
  mode             text not null check (mode in ('silent', 'read')),
  duration_seconds integer check (duration_seconds between 1 and 86400),
  created_at       timestamptz not null default now()
);

create index on public.prayer_events (created_at desc);

alter table public.prayer_events enable row level security;

-- 공개 SELECT: 누구나 익명 이벤트를 볼 수 있음 (개인정보 없음)
create policy "prayer_events_select_public" on public.prayer_events
  for select using (true);

-- INSERT 정책 없음 (deny by default) — 트리거/service role만 기록 가능

-- ============================================================
-- 2. 트리거 — 기도 세션 저장 시 익명 이벤트 자동 기록
--    security definer: RLS 우회하여 집계 테이블에 기록 (정당한 용도)
-- ============================================================
create or replace function public.log_prayer_event()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.prayer_events (country_code, mode, duration_seconds)
  select c.code, new.mode, new.duration_seconds
  from public.countries c
  where c.id = new.country_id;
  return new;
end;
$$;

create trigger on_prayer_session_created
  after insert on public.prayer_sessions
  for each row execute function public.log_prayer_event();
