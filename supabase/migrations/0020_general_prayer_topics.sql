-- 0020_general_prayer_topics.sql
-- 아직 기도제목이 없는 나머지 나라를 위한 공통 기도제목 4개 (ko/en)
--
-- 모든 나라에 똑같이 해당하는 기도만 담는다. 나라별 정치·종교·박해 상황은
-- 출처 없이 단정하지 않는다 (SECURITY.md §6). 나라별 글이 준비되면 이 행을 archived로 바꾼다.
-- 전부 draft로 넣는다. 게시는 supabase/drafts/publish_prayer_topics.sql 참고.

create temporary table general_topics (
  sort_order int, category text,
  title_ko text, body_ko text, title_en text, body_en text
) on commit drop;

insert into general_topics values
(1, 'church', '이 땅의 교회를 위해', '이 나라의 교회와 성도들이 말씀 안에 굳게 서고, 사랑으로 하나 되어 이웃을 섬기도록 기도합니다.', 'For the church in this nation', 'Pray that churches and believers here stand firm in Scripture and serve their neighbours, united in love.'),
(2, 'mission', '복음을 듣지 못한 이들을 위해', '아직 예수 그리스도를 알지 못하는 이들이 자기 언어로 복음을 듣고 만날 수 있도록 기도합니다.', 'For those who have not heard', 'Pray that people who do not yet know Jesus Christ hear the gospel in their own language.'),
(3, 'peace', '지도자와 평화를 위해', '이 나라의 지도자들이 지혜와 정직으로 다스리고, 모든 사람이 정의와 평화를 누리도록 기도합니다.', 'For leaders and peace', 'Pray that leaders govern with wisdom and integrity, and that all people know justice and peace.'),
(4, 'children', '다음 세대를 위해', '어린이와 청년들이 안전하게 자라며 배우고, 하나님 안에서 소망을 발견하도록 기도합니다.', 'For the next generation', 'Pray that children and young people grow and learn in safety and discover hope in God.');

create temporary table general_targets on commit drop as
select c.id as country_id, c.code
from public.countries c
where c.status = 'published'
  and not exists (
    select 1 from public.prayer_topics t
    where t.country_id = c.id
      and t.id <> all (array(
        select md5('pfw-0020-' || c.code || '-' || g.sort_order)::uuid from general_topics g
      ))
  );

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
select md5('pfw-0020-' || c.code || '-' || g.sort_order)::uuid, c.country_id, g.category, g.sort_order, 'draft', false
from general_targets c cross join general_topics g
on conflict (id) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select md5('pfw-0020-' || c.code || '-' || g.sort_order)::uuid, l.locale,
       case l.locale when 'ko' then g.title_ko else g.title_en end,
       case l.locale when 'ko' then g.body_ko else g.body_en end
from general_targets c
cross join general_topics g
cross join (values ('ko'), ('en')) as l(locale)
on conflict (topic_id, locale) do nothing;
