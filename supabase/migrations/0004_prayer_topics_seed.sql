-- 0004_prayer_topics_seed.sql
-- 초기 30개 핵심 국가 중 수단(SD) 기도제목 시드 (MVP 검증용)
-- ko/en 번역 포함. 출처·검증 정책(SECURITY.md §6)은 콘텐츠 운영 시 적용.

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values
  (gen_random_uuid(), (select id from public.countries where code = 'SD'), 'persecution', 1, 'published', true),
  (gen_random_uuid(), (select id from public.countries where code = 'SD'), 'church', 2, 'published', false),
  (gen_random_uuid(), (select id from public.countries where code = 'SD'), 'disaster', 3, 'published', false),
  (gen_random_uuid(), (select id from public.countries where code = 'SD'), 'peace', 4, 'published', false);

-- 위 INSERT에서 생성된 id를 활용하기 위해 CTE로 재시드
-- (id를 알 수 없으므로 country_id + category + sort_order 매칭으로 번역 연결)
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select pt.id, 'ko', t.title, t.body
from public.prayer_topics pt
cross join lateral (
  values
    ('persecution', 1, '전쟁으로 고통받는 사람들을 위해', '수단의 분쟁으로 피해를 입은 모든 이들을 위해 기도합니다.'),
    ('church', 2, '현지 교회를 위해', '수단의 교회가 용기와 지혜로 사역을 이어가도록 기도합니다.'),
    ('disaster', 3, '인도적 위기 속 가족들을 위해', '피난민과 실향민 가정이 필요한 도움을 받도록 기도합니다.'),
    ('peace', 4, '평화를 위해', '수단에 지속적인 평화가 임하도록 기도합니다.')
) as t(category, sort_order, title, body)
where pt.country_id = (select id from public.countries where code = 'SD')
  and pt.category = t.category
  and pt.sort_order = t.sort_order
  and pt.status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select pt.id, 'en', t.title, t.body
from public.prayer_topics pt
cross join lateral (
  values
    ('persecution', 1, 'For those suffering from war', 'Pray for all those affected by conflict in Sudan.'),
    ('church', 2, 'For the local church', 'Pray that the church in Sudan continues its ministry with courage and wisdom.'),
    ('disaster', 3, 'For families in the humanitarian crisis', 'Pray that displaced families receive the help they need.'),
    ('peace', 4, 'For peace', 'Pray for lasting peace in Sudan.')
) as t(category, sort_order, title, body)
where pt.country_id = (select id from public.countries where code = 'SD')
  and pt.category = t.category
  and pt.sort_order = t.sort_order
  and pt.status = 'published'
on conflict (topic_id, locale) do nothing;
