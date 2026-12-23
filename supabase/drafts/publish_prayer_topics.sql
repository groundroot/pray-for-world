-- 검토를 마친 초안 기도제목 게시. 마이그레이션이 아니다 — 필요한 문장만 골라 실행한다.
-- 되돌리려면 같은 where 조건에서 status를 'draft'로 바꾼다.

-- 1) 핵심 10개국 (0019)
update public.prayer_topics t
set status = 'published', updated_at = now()
from public.countries c
where c.id = t.country_id
  and t.status = 'draft'
  and t.id = md5('pfw-0019-' || c.code || '-' || t.sort_order)::uuid;

-- 2) 나머지 나라의 공통 기도제목 (0020)
update public.prayer_topics t
set status = 'published', updated_at = now()
from public.countries c
where c.id = t.country_id
  and t.status = 'draft'
  and t.id = md5('pfw-0020-' || c.code || '-' || t.sort_order)::uuid;
