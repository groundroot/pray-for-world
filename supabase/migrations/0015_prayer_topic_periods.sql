-- 0015_prayer_topic_periods.sql
-- 기도제목 기간 기반 버전관리
-- valid_until is null = 현재 진행 중, valid_until is not null = 이전 히스토리
-- supersedes = 이전 버전 참조 (선택적 버전 체인)

alter table public.prayer_topics
  add column if not exists valid_from date,
  add column if not exists valid_until date,
  add column if not exists supersedes uuid references public.prayer_topics (id);

-- 현재/이전 기도제목 조회 성능용 부분 인덱스
create index if not exists prayer_topics_country_valid_idx
  on public.prayer_topics (country_id, valid_from desc)
  where status = 'published';
