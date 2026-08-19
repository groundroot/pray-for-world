-- MVP Phase 5 콘텐츠 게이트: 핵심 국가 우선 노출 목록을 30개로 맞춘다.
-- 상세 지표/기도제목의 공개 여부는 각 테이블의 published 게이트가 별도로 보호한다.

update public.countries
set is_priority = true,
    updated_at = now()
where code in (
  'MY', 'PH', 'TH', 'KH', 'LK',
  'TZ', 'ET', 'UG', 'CD', 'EG', 'RU'
)
and status = 'published';
