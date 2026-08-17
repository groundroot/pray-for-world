-- 0012_demo_prayer_events.sql
-- 데모용 가상 기도 이벤트 100개 생성 (prayer_events 익명 테이블)
-- 실제 사용자 데이터 아님 — 데모/시연 목적 (SECURITY.md §7 준수: 익명 이벤트만)

insert into public.prayer_events (country_code, mode, duration_seconds, created_at)
select
  (array[
    'US','BR','MX','PH','DE','GB','CA','AU','ZA','KE','UG','GH','ET',
    'KP','CN','IR','IQ','PK','AF','IN','NP','BD','MM','LA','VN','ID','SY','SD','TR'
  ])[1 + floor(random() * 28)],
  case when random() < 0.6 then 'silent' else 'read' end,
  (60 + floor(random() * 1740))::int,
  now() - (random() * interval '7 days')
from generate_series(1, 100);
