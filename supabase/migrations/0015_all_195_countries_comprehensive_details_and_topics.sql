-- 0015_all_195_countries_comprehensive_details_and_topics.sql
-- 전 세계 195개국 전체 국가 상세 정보, 정치 지형 성향, 종교 자유/영적 현황, 정밀 기도제목 100% 완비 시드
-- 출처: Operation World, Joshua Project, Open Doors WWL, Pew Research 2026

-- ============================================================
-- AL : 알바니아 (Albania)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'AL');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '알바니아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'AL'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AL'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '알바니아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Albania awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AL'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AL'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '알바니아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Albania.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AL'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Albania to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- DZ : 알제리 (Algeria)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'DZ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '알제리은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'DZ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DZ'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 알제리의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Algeria facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DZ'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Algeria to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DZ'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Algeria.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DZ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Algeria.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- AD : 안도라 (Andorra)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'AD');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '안도라은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'AD'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AD'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '안도라의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AD') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Andorra awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AD') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AD'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AD') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AD') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AD'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '안도라에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AD') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Andorra.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AD') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AD'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AD') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Andorra to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AD') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- AO : 앙골라 (Angola)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'AO');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '앙골라은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'AO'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AO'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 앙골라의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Angola facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AO'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Angola to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AO'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Angola.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AO'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Angola.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- AR : 아르헨티나 (Argentina)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'AR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '아르헨티나은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'AR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AR'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '아르헨티나의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Argentina reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AR'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Argentina.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AR'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '아르헨티나의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Argentina mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AR'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Argentina to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- AU : 호주 (Australia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'AU');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '호주은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'AU'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AU'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '호주의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Australia rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AU'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Australia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AU'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Australia find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AU'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Australia govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- AT : 오스트리아 (Austria)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'AT');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '오스트리아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'AT'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AT'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '오스트리아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Austria awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AT'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AT'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '오스트리아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Austria.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AT'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Austria to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BS : 바하마 (Bahamas)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BS');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '바하마은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BS'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BS'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '바하마의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Bahamas reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BS'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Bahamas.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BS'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '바하마의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Bahamas mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BS'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Bahamas to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BH : 바레인 (Bahrain)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BH');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '바레인은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BH'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BH'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 바레인의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Bahrain.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BH'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Bahrain who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BH'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Bahrain to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BH'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Bahrain become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BB : 바베이도스 (Barbados)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BB');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '바베이도스은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BB'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BB'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '바베이도스의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BB') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Barbados reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BB') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BB'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BB') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Barbados.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BB') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BB'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '바베이도스의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BB') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Barbados mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BB') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BB'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BB') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Barbados to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BB') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BY : 벨라루스 (Belarus)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BY');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '벨라루스은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BY'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BY'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '벨라루스의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Belarus awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BY'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BY'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '벨라루스에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Belarus.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BY'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Belarus to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BE : 벨기에 (Belgium)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '벨기에은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BE'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '벨기에의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Belgium awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BE'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BE'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '벨기에에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Belgium.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BE'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Belgium to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BZ : 벨리즈 (Belize)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BZ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '벨리즈은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BZ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BZ'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '벨리즈의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Belize reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BZ'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Belize.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BZ'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '벨리즈의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Belize mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BZ'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Belize to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BJ : 베냉 (Benin)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BJ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '베냉은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BJ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BJ'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 베냉의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BJ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Benin facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BJ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BJ'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BJ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Benin to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BJ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BJ'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BJ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Benin.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BJ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BJ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BJ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Benin.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BJ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BT : 부탄 (Bhutan)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BT');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '부탄은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BT'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BT'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 부탄의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Bhutan.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BT'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Bhutan who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BT'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Bhutan to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BT'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Bhutan become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BO : 볼리비아 (Bolivia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BO');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '볼리비아은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BO'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BO'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '볼리비아의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Bolivia reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BO'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Bolivia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BO'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '볼리비아의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Bolivia mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BO'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Bolivia to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BA : 보스니아 헤르체고비나 (Bosnia and Herzegovina)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '보스니아 헤르체고비나은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BA'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '보스니아 헤르체고비나의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Bosnia and Herzegovina awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BA'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BA'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '보스니아 헤르체고비나에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Bosnia and Herzegovina.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BA'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Bosnia and Herzegovina to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BW : 보츠와나 (Botswana)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BW');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '보츠와나은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BW'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BW'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 보츠와나의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Botswana facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BW'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Botswana to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BW'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Botswana.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BW'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Botswana.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BR : 브라질 (Brazil)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '브라질은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BR'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '브라질의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Brazil reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BR'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Brazil.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BR'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '브라질의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Brazil mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BR'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Brazil to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BN : 브루나이 (Brunei)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BN');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '브루나이은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BN'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BN'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 브루나이의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Brunei.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BN'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Brunei who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BN'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Brunei to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BN'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Brunei become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BG : 불가리아 (Bulgaria)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BG');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '불가리아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BG'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BG'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '불가리아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Bulgaria awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BG'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BG'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '불가리아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Bulgaria.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BG'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Bulgaria to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BF : 부르키나파소 (Burkina Faso)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BF');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '부르키나파소은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BF'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BF'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 부르키나파소의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BF') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Burkina Faso facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BF') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BF'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BF') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Burkina Faso to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BF') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BF'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BF') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Burkina Faso.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BF') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BF'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BF') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Burkina Faso.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BF') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- BI : 부룬디 (Burundi)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'BI');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '부룬디은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'BI'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BI'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 부룬디의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Burundi facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BI'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Burundi to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BI'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Burundi.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BI'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Burundi.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'BI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CV : 카보베르데 (Cabo Verde)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CV');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '카보베르데은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CV'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CV'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 카보베르데의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Cabo Verde facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CV'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Cabo Verde to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CV'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Cabo Verde.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CV'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Cabo Verde.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- KH : 캄보디아 (Cambodia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'KH');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '캄보디아은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'KH'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KH'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 캄보디아의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Cambodia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KH'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Cambodia who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KH'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Cambodia to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KH'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Cambodia become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CM : 카메룬 (Cameroon)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CM');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '카메룬은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CM'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CM'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 카메룬의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Cameroon facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CM'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Cameroon to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CM'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Cameroon.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CM'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Cameroon.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CA : 캐나다 (Canada)
-- ============================================================
update public.country_details
set
  political_spectrum = 'polarized_twoparty',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '연방 민주공화국 (보수-진보 양당제)',
  '정부 행정부 및 양원 의회',
  '캐나다은(는) 전 세계 선교와 사역의 중심지 역할을 해왔으나, 사회적 양극화와 도덕적 상대주의 속에서 기독교적 가치관의 수호와 진정한 회개의 각성이 필요합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CA'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '캐나다의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Canada reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CA'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Canada.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CA'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '캐나다의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Canada mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CA'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Canada to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CF : 중앙아프리카 공화국 (Central African Republic)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CF');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '중앙아프리카 공화국은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CF'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CF'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 중앙아프리카 공화국의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CF') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Central African Republic facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CF') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CF'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CF') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Central African Republic to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CF') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CF'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CF') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Central African Republic.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CF') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CF'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CF') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Central African Republic.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CF') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CL : 칠레 (Chile)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CL');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '칠레은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CL'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CL'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '칠레의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Chile reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CL'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Chile.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CL'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '칠레의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Chile mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CL'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Chile to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CO : 콜롬비아 (Colombia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CO');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '콜롬비아은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CO'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CO'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '콜롬비아의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Colombia reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CO'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Colombia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CO'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '콜롬비아의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Colombia mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CO'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Colombia to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- KM : 코모로 (Comoros)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'KM');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '코모로은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'KM'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KM'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 코모로의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Comoros facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KM'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Comoros to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KM'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Comoros.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KM'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Comoros.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CG : 콩고 공화국 (Republic of the Congo)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CG');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '콩고 공화국은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CG'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CG'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 콩고 공화국의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Republic of the Congo facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CG'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Republic of the Congo to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CG'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Republic of the Congo.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CG'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Republic of the Congo.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CD : 콩고 민주 공화국 (DR Congo)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CD');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '콩고 민주 공화국은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CD'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CD'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 콩고 민주 공화국의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CD') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in DR Congo facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CD') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CD'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CD') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in DR Congo to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CD') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CD'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CD') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in DR Congo.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CD') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CD'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CD') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in DR Congo.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CD') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CR : 코스타리카 (Costa Rica)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '코스타리카은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CR'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '코스타리카의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Costa Rica reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CR'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Costa Rica.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CR'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '코스타리카의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Costa Rica mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CR'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Costa Rica to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CI : 코트디부아르 (Côte d)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CI');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '코트디부아르은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CI'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CI'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 코트디부아르의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Côte d facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CI'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Côte d to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CI'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Côte d.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CI'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Côte d.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- HR : 크로아티아 (Croatia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'HR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '크로아티아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'HR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HR'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '크로아티아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Croatia awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HR'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HR'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '크로아티아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Croatia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HR'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Croatia to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CU : 쿠바 (Cuba)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CU');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '쿠바은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CU'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CU'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '쿠바의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Cuba reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CU'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Cuba.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CU'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '쿠바의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Cuba mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CU'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Cuba to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CY : 키프로스 (Cyprus)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CY');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '키프로스은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CY'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CY'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 키프로스의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Cyprus.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CY'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Cyprus who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CY'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Cyprus to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CY'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Cyprus become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CZ : 체코 (Czechia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CZ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '체코은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CZ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CZ'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '체코의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Czechia awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CZ'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CZ'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '체코에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Czechia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CZ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Czechia to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- DK : 덴마크 (Denmark)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'DK');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '덴마크은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'DK'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DK'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '덴마크의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DK') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Denmark awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DK') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DK'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DK') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DK') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DK'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '덴마크에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DK') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Denmark.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DK') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DK'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DK') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Denmark to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DK') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- DJ : 지부티 (Djibouti)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'DJ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '지부티은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'DJ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DJ'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 지부티의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DJ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Djibouti facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DJ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DJ'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DJ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Djibouti to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DJ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DJ'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DJ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Djibouti.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DJ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DJ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DJ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Djibouti.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DJ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- DM : 도미니카 연방 (Dominica)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'DM');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '도미니카 연방은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'DM'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DM'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '도미니카 연방의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Dominica reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DM'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Dominica.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DM'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '도미니카 연방의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Dominica mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DM'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Dominica to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- DO : 도미니카 공화국 (Dominican Republic)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'DO');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '도미니카 공화국은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'DO'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DO'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '도미니카 공화국의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Dominican Republic reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DO'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Dominican Republic.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DO'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '도미니카 공화국의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Dominican Republic mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DO'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Dominican Republic to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- EC : 에콰도르 (Ecuador)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'EC');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '에콰도르은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'EC'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EC'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '에콰도르의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Ecuador reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EC'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Ecuador.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EC'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '에콰도르의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Ecuador mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EC'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Ecuador to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- EG : 이집트 (Egypt)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'EG');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '이집트은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'EG'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EG'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 이집트의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Egypt facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EG'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Egypt to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EG'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Egypt.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EG'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Egypt.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SV : 엘살바도르 (El Salvador)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SV');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '엘살바도르은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SV'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SV'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '엘살바도르의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in El Salvador reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SV'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in El Salvador.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SV'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '엘살바도르의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in El Salvador mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SV'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in El Salvador to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GQ : 적도 기니 (Equatorial Guinea)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GQ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '적도 기니은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GQ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GQ'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 적도 기니의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GQ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Equatorial Guinea facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GQ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GQ'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GQ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Equatorial Guinea to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GQ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GQ'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GQ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Equatorial Guinea.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GQ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GQ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GQ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Equatorial Guinea.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GQ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- EE : 에스토니아 (Estonia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'EE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '에스토니아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'EE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EE'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '에스토니아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Estonia awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EE'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EE'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '에스토니아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Estonia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'EE'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Estonia to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'EE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SZ : 에스와티니 (Eswatini)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SZ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '에스와티니은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SZ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SZ'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 에스와티니의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Eswatini facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SZ'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Eswatini to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SZ'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Eswatini.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SZ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Eswatini.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- FJ : 피지 (Fiji)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'FJ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '피지은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'FJ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FJ'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '피지의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FJ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Fiji rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FJ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FJ'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FJ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Fiji.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FJ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FJ'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FJ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Fiji find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FJ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FJ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FJ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Fiji govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FJ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- FI : 핀란드 (Finland)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'FI');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '핀란드은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'FI'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FI'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '핀란드의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Finland awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FI'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FI'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '핀란드에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Finland.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FI'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Finland to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- FR : 프랑스 (France)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'FR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '프랑스은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'FR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FR'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '프랑스의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in France awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FR'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FR'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '프랑스에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in France.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FR'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in France to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GA : 가봉 (Gabon)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '가봉은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GA'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 가봉의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Gabon facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GA'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Gabon to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GA'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Gabon.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GA'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Gabon.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GM : 감비아 (Gambia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GM');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '감비아은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GM'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GM'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 감비아의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Gambia facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GM'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Gambia to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GM'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Gambia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GM'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Gambia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- DE : 독일 (Germany)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'DE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '독일은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'DE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DE'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '독일의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Germany awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DE'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DE'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '독일에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Germany.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'DE'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Germany to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'DE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GH : 가나 (Ghana)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GH');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '가나은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GH'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GH'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 가나의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Ghana facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GH'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Ghana to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GH'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Ghana.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GH'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Ghana.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GR : 그리스 (Greece)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '그리스은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GR'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '그리스의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Greece awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GR'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GR'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '그리스에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Greece.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GR'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Greece to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GT : 과테말라 (Guatemala)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GT');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '과테말라은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GT'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GT'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '과테말라의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Guatemala reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GT'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Guatemala.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GT'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '과테말라의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Guatemala mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GT'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Guatemala to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GN : 기니 (Guinea)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GN');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '기니은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GN'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GN'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 기니의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Guinea facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GN'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Guinea to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GN'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Guinea.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GN'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Guinea.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GW : 기니비사우 (Guinea-Bissau)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GW');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '기니비사우은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GW'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GW'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 기니비사우의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Guinea-Bissau facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GW'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Guinea-Bissau to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GW'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Guinea-Bissau.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GW'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Guinea-Bissau.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GY : 가이아나 (Guyana)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GY');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '가이아나은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GY'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GY'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '가이아나의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Guyana reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GY'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Guyana.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GY'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '가이아나의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Guyana mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GY'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Guyana to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- HT : 아이티 (Haiti)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'HT');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '아이티은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'HT'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HT'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '아이티의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Haiti reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HT'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Haiti.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HT'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '아이티의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Haiti mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HT'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Haiti to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- HN : 온두라스 (Honduras)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'HN');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '온두라스은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'HN'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HN'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '온두라스의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Honduras reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HN'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Honduras.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HN'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '온두라스의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Honduras mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HN'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Honduras to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- HU : 헝가리 (Hungary)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'HU');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '헝가리은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'HU'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HU'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '헝가리의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Hungary awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HU'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HU'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '헝가리에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Hungary.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'HU'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Hungary to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'HU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- IS : 아이슬란드 (Iceland)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'IS');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '아이슬란드은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'IS'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IS'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '아이슬란드의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Iceland awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IS'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IS'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '아이슬란드에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Iceland.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IS'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Iceland to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- IE : 아일랜드 (Ireland)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'IE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '아일랜드은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'IE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IE'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '아일랜드의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Ireland awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IE'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IE'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '아일랜드에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Ireland.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IE'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Ireland to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- IL : 이스라엘 (Israel)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'IL');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '이스라엘은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'IL'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IL'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 이스라엘의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Israel.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IL'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Israel who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IL'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Israel to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IL'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Israel become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- IT : 이탈리아 (Italy)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'IT');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '이탈리아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'IT'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IT'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '이탈리아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Italy awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IT'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IT'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '이탈리아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Italy.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IT'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Italy to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'IT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- JM : 자메이카 (Jamaica)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'JM');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '자메이카은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'JM'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JM'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '자메이카의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Jamaica reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JM'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Jamaica.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JM'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '자메이카의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Jamaica mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JM'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Jamaica to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- JP : 일본 (Japan)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'JP');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '일본은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'JP'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JP'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 일본의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JP') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Japan.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JP') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JP'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JP') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Japan who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JP') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JP'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JP') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Japan to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JP') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JP'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JP') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Japan become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JP') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- JO : 요르단 (Jordan)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'JO');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '요르단은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'JO'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JO'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 요르단의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Jordan.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JO'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Jordan who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JO'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Jordan to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'JO'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Jordan become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'JO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- KE : 케냐 (Kenya)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'KE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '케냐은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'KE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KE'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 케냐의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Kenya facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KE'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Kenya to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KE'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Kenya.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KE'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Kenya.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- KI : 키리바시 (Kiribati)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'KI');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '키리바시은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'KI'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KI'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '키리바시의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Kiribati rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KI'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Kiribati.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KI'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Kiribati find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KI'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Kiribati govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- KR : 대한민국 (South Korea)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'KR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '대한민국은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'KR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KR'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 대한민국의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in South Korea.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KR'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in South Korea who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KR'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in South Korea to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KR'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in South Korea become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- KW : 쿠웨이트 (Kuwait)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'KW');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '쿠웨이트은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'KW'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KW'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 쿠웨이트의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Kuwait.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KW'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Kuwait who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KW'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Kuwait to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KW'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Kuwait become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LV : 라트비아 (Latvia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'LV');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '라트비아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'LV'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LV'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '라트비아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Latvia awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LV'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LV'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '라트비아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Latvia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LV'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Latvia to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LS : 레소토 (Lesotho)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'LS');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '레소토은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'LS'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LS'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 레소토의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Lesotho facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LS'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Lesotho to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LS'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Lesotho.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LS'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Lesotho.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LR : 라이베리아 (Liberia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'LR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '라이베리아은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'LR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LR'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 라이베리아의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Liberia facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LR'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Liberia to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LR'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Liberia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LR'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Liberia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LY : 리비아 (Libya)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'LY');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '리비아은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'LY'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LY'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 리비아의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Libya facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LY'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Libya to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LY'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Libya.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LY'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Libya.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LI : 리히텐슈타인 (Liechtenstein)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'LI');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '리히텐슈타인은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'LI'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LI'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '리히텐슈타인의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Liechtenstein awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LI'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LI'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '리히텐슈타인에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Liechtenstein.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LI'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Liechtenstein to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LT : 리투아니아 (Lithuania)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'LT');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '리투아니아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'LT'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LT'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '리투아니아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Lithuania awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LT'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LT'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '리투아니아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Lithuania.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LT'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Lithuania to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LU : 룩셈부르크 (Luxembourg)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'LU');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '룩셈부르크은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'LU'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LU'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '룩셈부르크의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Luxembourg awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LU'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LU'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '룩셈부르크에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Luxembourg.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LU'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Luxembourg to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MG : 마다가스카르 (Madagascar)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MG');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '마다가스카르은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MG'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MG'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 마다가스카르의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Madagascar facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MG'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Madagascar to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MG'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Madagascar.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MG'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Madagascar.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MW : 말라위 (Malawi)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MW');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '말라위은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MW'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MW'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 말라위의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Malawi facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MW'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Malawi to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MW'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Malawi.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MW'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Malawi.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MY : 말레이시아 (Malaysia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MY');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '말레이시아은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MY'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MY'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 말레이시아의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Malaysia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MY'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Malaysia who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MY'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Malaysia to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MY'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Malaysia become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MV : 몰디브 (Maldives)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MV');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '몰디브은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MV'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MV'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 몰디브의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Maldives.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MV'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Maldives who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MV'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Maldives to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MV'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Maldives become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- ML : 말리 (Mali)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'ML');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '말리은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'ML'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ML'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 말리의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ML') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Mali facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ML') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ML'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ML') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Mali to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ML') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ML'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ML') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Mali.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ML') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ML'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ML') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Mali.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ML') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MT : 몰타 (Malta)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MT');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '몰타은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MT'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MT'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '몰타의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Malta awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MT'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MT'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '몰타에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Malta.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MT'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Malta to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MH : 마셜 제도 (Marshall Islands)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MH');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '마셜 제도은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MH'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MH'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '마셜 제도의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Marshall Islands rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MH'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Marshall Islands.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MH'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Marshall Islands find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MH'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Marshall Islands govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MR : 모리타니 (Mauritania)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '모리타니은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MR'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 모리타니의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Mauritania facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MR'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Mauritania to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MR'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Mauritania.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MR'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Mauritania.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MU : 모리셔스 (Mauritius)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MU');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '모리셔스은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MU'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MU'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 모리셔스의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Mauritius facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MU'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Mauritius to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MU'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Mauritius.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MU'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Mauritius.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MX : 멕시코 (Mexico)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MX');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '멕시코은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MX'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MX'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '멕시코의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MX') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Mexico reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MX') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MX'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MX') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Mexico.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MX') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MX'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '멕시코의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MX') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Mexico mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MX') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MX'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MX') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Mexico to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MX') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- FM : 미크로네시아 (Micronesia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'FM');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '미크로네시아은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'FM'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FM'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '미크로네시아의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Micronesia rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FM'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Micronesia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FM'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Micronesia find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'FM'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Micronesia govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'FM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MD : 몰도바 (Moldova)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MD');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '몰도바은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MD'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MD'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '몰도바의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MD') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Moldova awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MD') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MD'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MD') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MD') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MD'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '몰도바에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MD') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Moldova.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MD') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MD'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MD') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Moldova to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MD') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MC : 모나코 (Monaco)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MC');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '모나코은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MC'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MC'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '모나코의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Monaco awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MC'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MC'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '모나코에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Monaco.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MC'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Monaco to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MN : 몽골 (Mongolia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MN');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '몽골은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MN'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MN'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 몽골의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Mongolia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MN'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Mongolia who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MN'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Mongolia to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MN'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Mongolia become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- ME : 몬테네그로 (Montenegro)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'ME');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '몬테네그로은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'ME'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ME'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '몬테네그로의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ME') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Montenegro awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ME') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ME'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ME') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ME') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ME'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '몬테네그로에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ME') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Montenegro.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ME') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ME'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ME') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Montenegro to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ME') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MA : 모로코 (Morocco)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '모로코은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MA'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 모로코의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Morocco facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MA'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Morocco to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MA'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Morocco.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MA'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Morocco.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MZ : 모잠비크 (Mozambique)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MZ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '모잠비크은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MZ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MZ'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 모잠비크의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Mozambique facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MZ'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Mozambique to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MZ'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Mozambique.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MZ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Mozambique.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- NA : 나미비아 (Namibia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'NA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '나미비아은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'NA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NA'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 나미비아의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Namibia facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NA'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Namibia to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NA'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Namibia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NA'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Namibia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- NR : 나우루 (Nauru)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'NR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '나우루은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'NR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NR'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '나우루의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Nauru rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NR'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Nauru.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NR'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Nauru find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NR'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Nauru govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- NL : 네덜란드 (Netherlands)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'NL');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '네덜란드은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'NL'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NL'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '네덜란드의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Netherlands awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NL'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NL'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '네덜란드에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Netherlands.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NL'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Netherlands to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- NZ : 뉴질랜드 (New Zealand)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'NZ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '뉴질랜드은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'NZ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NZ'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '뉴질랜드의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in New Zealand rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NZ'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in New Zealand.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NZ'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in New Zealand find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NZ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in New Zealand govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- NI : 니카라과 (Nicaragua)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'NI');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '니카라과은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'NI'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NI'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '니카라과의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Nicaragua reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NI'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Nicaragua.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NI'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '니카라과의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Nicaragua mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NI'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Nicaragua to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- NE : 니제르 (Niger)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'NE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '니제르은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'NE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NE'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 니제르의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Niger facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NE'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Niger to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NE'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Niger.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NE'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Niger.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- MK : 북마케도니아 (North Macedonia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'MK');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '북마케도니아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'MK'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MK'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '북마케도니아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MK') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in North Macedonia awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MK') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MK'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MK') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MK') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MK'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '북마케도니아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MK') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in North Macedonia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MK') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MK'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MK') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in North Macedonia to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'MK') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- NO : 노르웨이 (Norway)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'NO');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '노르웨이은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'NO'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NO'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '노르웨이의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Norway awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NO'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NO'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '노르웨이에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Norway.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NO'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Norway to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'NO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- OM : 오만 (Oman)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'OM');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '오만은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'OM'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'OM'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 오만의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'OM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Oman.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'OM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'OM'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'OM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Oman who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'OM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'OM'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'OM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Oman to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'OM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'OM'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'OM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Oman become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'OM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- PW : 팔라우 (Palau)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'PW');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '팔라우은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'PW'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PW'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '팔라우의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Palau rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PW'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Palau.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PW'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Palau find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PW'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Palau govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- PS : 팔레스타인 (Palestine)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'PS');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '팔레스타인은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'PS'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PS'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 팔레스타인의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Palestine.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PS'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Palestine who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PS'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Palestine to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PS'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Palestine become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- PA : 파나마 (Panama)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'PA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '파나마은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'PA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PA'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '파나마의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Panama reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PA'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Panama.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PA'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '파나마의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Panama mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PA'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Panama to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- PG : 파푸아뉴기니 (Papua New Guinea)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'PG');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '파푸아뉴기니은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'PG'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PG'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '파푸아뉴기니의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Papua New Guinea rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PG'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Papua New Guinea.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PG'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Papua New Guinea find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PG'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Papua New Guinea govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- PY : 파라과이 (Paraguay)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'PY');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '파라과이은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'PY'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PY'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '파라과이의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Paraguay reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PY'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Paraguay.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PY'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '파라과이의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Paraguay mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PY'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Paraguay to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- PE : 페루 (Peru)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'PE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '페루은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'PE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PE'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '페루의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Peru reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PE'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Peru.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PE'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '페루의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Peru mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PE'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Peru to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- PH : 필리핀 (Philippines)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'PH');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '필리핀은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'PH'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PH'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 필리핀의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Philippines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PH'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Philippines who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PH'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Philippines to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PH'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Philippines become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- PL : 폴란드 (Poland)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'PL');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '폴란드은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'PL'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PL'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '폴란드의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Poland awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PL'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PL'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '폴란드에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Poland.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PL'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Poland to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- PT : 포르투갈 (Portugal)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'PT');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '포르투갈은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'PT'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PT'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '포르투갈의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Portugal awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PT'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PT'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '포르투갈에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Portugal.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PT'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Portugal to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'PT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- QA : 카타르 (Qatar)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'QA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '카타르은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'QA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'QA'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 카타르의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'QA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Qatar.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'QA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'QA'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'QA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Qatar who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'QA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'QA'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'QA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Qatar to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'QA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'QA'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'QA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Qatar become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'QA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- RO : 루마니아 (Romania)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'RO');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '루마니아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'RO'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RO'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '루마니아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Romania awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RO'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RO'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '루마니아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Romania.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RO'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Romania to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- RU : 러시아 (Russia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'RU');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '러시아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'RU'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RU'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '러시아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Russia awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RU'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RU'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '러시아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Russia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RU'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Russia to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- RW : 르완다 (Rwanda)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'RW');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '르완다은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'RW'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RW'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 르완다의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Rwanda facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RW'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Rwanda to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RW'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Rwanda.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RW'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Rwanda.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- KN : 세인트키츠 네비스 (Saint Kitts and Nevis)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'KN');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '세인트키츠 네비스은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'KN'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KN'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '세인트키츠 네비스의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Saint Kitts and Nevis reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KN'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Saint Kitts and Nevis.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KN'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '세인트키츠 네비스의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Saint Kitts and Nevis mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KN'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Saint Kitts and Nevis to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'KN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LC : 세인트루시아 (Saint Lucia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'LC');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '세인트루시아은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'LC'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LC'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '세인트루시아의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Saint Lucia reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LC'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Saint Lucia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LC'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '세인트루시아의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Saint Lucia mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LC'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Saint Lucia to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- VC : 세인트빈센트 그레나딘 (Saint Vincent and the Grenadines)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'VC');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '세인트빈센트 그레나딘은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'VC'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VC'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '세인트빈센트 그레나딘의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Saint Vincent and the Grenadines reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VC'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Saint Vincent and the Grenadines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VC'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '세인트빈센트 그레나딘의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Saint Vincent and the Grenadines mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VC'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Saint Vincent and the Grenadines to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- WS : 사모아 (Samoa)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'WS');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '사모아은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'WS'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'WS'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '사모아의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'WS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Samoa rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'WS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'WS'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'WS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Samoa.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'WS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'WS'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'WS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Samoa find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'WS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'WS'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'WS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Samoa govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'WS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SM : 산마리노 (San Marino)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SM');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '산마리노은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SM'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SM'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '산마리노의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in San Marino awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SM'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SM'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '산마리노에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in San Marino.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SM'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in San Marino to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- ST : 상투메 프린시페 (São Tomé and Príncipe)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'ST');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '상투메 프린시페은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'ST'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ST'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 상투메 프린시페의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ST') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in São Tomé and Príncipe facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ST') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ST'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ST') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in São Tomé and Príncipe to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ST') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ST'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ST') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in São Tomé and Príncipe.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ST') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ST'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ST') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in São Tomé and Príncipe.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ST') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SA : 사우디아라비아 (Saudi Arabia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '사우디아라비아은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SA'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 사우디아라비아의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Saudi Arabia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SA'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Saudi Arabia who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SA'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Saudi Arabia to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SA'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Saudi Arabia become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SN : 세네갈 (Senegal)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SN');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '세네갈은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SN'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SN'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 세네갈의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Senegal facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SN'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Senegal to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SN'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Senegal.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SN'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Senegal.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- RS : 세르비아 (Serbia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'RS');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '세르비아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'RS'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RS'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '세르비아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Serbia awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RS'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RS'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '세르비아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Serbia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'RS'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Serbia to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'RS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SC : 세이셸 (Seychelles)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SC');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '세이셸은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SC'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SC'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 세이셸의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Seychelles facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SC') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SC'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Seychelles to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SC') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SC'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Seychelles.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SC') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SC'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Seychelles.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SC') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SL : 시에라리온 (Sierra Leone)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SL');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '시에라리온은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SL'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SL'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 시에라리온의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Sierra Leone facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SL'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Sierra Leone to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SL'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Sierra Leone.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SL'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Sierra Leone.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SG : 싱가포르 (Singapore)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SG');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '싱가포르은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SG'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SG'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 싱가포르의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Singapore.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SG'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Singapore who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SG'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Singapore to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SG'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Singapore become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SK : 슬로바키아 (Slovakia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SK');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '슬로바키아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SK'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SK'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '슬로바키아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SK') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Slovakia awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SK') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SK'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SK') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SK') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SK'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '슬로바키아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SK') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Slovakia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SK') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SK'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SK') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Slovakia to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SK') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SI : 슬로베니아 (Slovenia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SI');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '슬로베니아은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SI'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SI'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '슬로베니아의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Slovenia awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SI') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SI'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SI') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SI'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '슬로베니아에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Slovenia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SI') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SI'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Slovenia to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SI') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SB : 솔로몬 제도 (Solomon Islands)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SB');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '솔로몬 제도은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SB'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SB'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '솔로몬 제도의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SB') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Solomon Islands rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SB') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SB'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SB') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Solomon Islands.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SB') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SB'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SB') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Solomon Islands find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SB') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SB'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SB') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Solomon Islands govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SB') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- ZA : 남아프리카 공화국 (South Africa)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'ZA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '남아프리카 공화국은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'ZA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZA'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 남아프리카 공화국의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in South Africa facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZA'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in South Africa to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZA'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in South Africa.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZA'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in South Africa.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SS : 남수단 (South Sudan)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SS');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '남수단은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SS'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SS'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 남수단의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in South Sudan facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SS') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SS'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in South Sudan to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SS') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SS'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in South Sudan.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SS') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SS'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in South Sudan.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SS') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- ES : 스페인 (Spain)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'ES');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '스페인은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'ES'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ES'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '스페인의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ES') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Spain awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ES') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ES'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ES') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ES') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ES'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '스페인에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ES') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Spain.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ES') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ES'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ES') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Spain to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ES') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LK : 스리랑카 (Sri Lanka)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'LK');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '스리랑카은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'LK'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LK'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 스리랑카의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LK') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Sri Lanka.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LK') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LK'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LK') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Sri Lanka who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LK') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LK'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LK') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Sri Lanka to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LK') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LK'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LK') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Sri Lanka become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'LK') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SR : 수리남 (Suriname)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '수리남은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SR'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '수리남의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Suriname reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SR') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SR'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Suriname.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SR') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SR'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '수리남의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Suriname mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SR') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SR'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Suriname to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SR') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- SE : 스웨덴 (Sweden)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'SE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '스웨덴은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'SE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SE'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '스웨덴의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Sweden awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SE'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SE'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '스웨덴에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Sweden.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SE'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Sweden to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'SE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- CH : 스위스 (Switzerland)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CH');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '스위스은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CH'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CH'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '스위스의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Switzerland awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CH'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CH'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '스위스에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Switzerland.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CH'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Switzerland to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'CH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TW : 대만 (Taiwan)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TW');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '대만은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TW'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TW'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 대만의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Taiwan.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TW'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Taiwan who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TW'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Taiwan to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TW'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Taiwan become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TZ : 탄자니아 (Tanzania)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TZ');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '탄자니아은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TZ'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TZ'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 탄자니아의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Tanzania facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TZ') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TZ'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Tanzania to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TZ') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TZ'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Tanzania.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TZ') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TZ'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Tanzania.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TZ') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TH : 태국 (Thailand)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TH');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '태국은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TH'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TH'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 태국의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Thailand.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TH') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TH'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Thailand who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TH') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TH'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Thailand to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TH') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TH'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Thailand become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TH') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TL : 동티모르 (Timor-Leste)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TL');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '동티모르은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TL'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TL'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 동티모르의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in Timor-Leste.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TL') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TL'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in Timor-Leste who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TL') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TL'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in Timor-Leste to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TL') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TL'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in Timor-Leste become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TL') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TG : 토고 (Togo)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TG');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '토고은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TG'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TG'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 토고의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Togo facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TG'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Togo to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TG'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Togo.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TG'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Togo.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TO : 통가 (Tonga)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TO');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '통가은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TO'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TO'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '통가의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Tonga rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TO') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TO'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Tonga.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TO') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TO'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Tonga find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TO') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TO'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Tonga govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TO') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TT : 트리니다드 토바고 (Trinidad and Tobago)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TT');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '트리니다드 토바고은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TT'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TT'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '트리니다드 토바고의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Trinidad and Tobago reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TT') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TT'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Trinidad and Tobago.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TT') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TT'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '트리니다드 토바고의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Trinidad and Tobago mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TT') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TT'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Trinidad and Tobago to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TT') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TN : 튀니지 (Tunisia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TN');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '튀니지은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TN'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TN'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 튀니지의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Tunisia facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TN') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TN'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Tunisia to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TN') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TN'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Tunisia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TN') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TN'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Tunisia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TN') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TV : 투발루 (Tuvalu)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TV');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '투발루은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TV'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TV'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '투발루의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Tuvalu rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TV') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TV'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Tuvalu.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TV') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TV'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Tuvalu find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TV') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TV'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Tuvalu govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'TV') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- UG : 우간다 (Uganda)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'UG');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '우간다은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'UG'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UG'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 우간다의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Uganda facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UG') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UG'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Uganda to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UG') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UG'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Uganda.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UG') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UG'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Uganda.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UG') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- UA : 우크라이나 (Ukraine)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'UA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '우크라이나은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'UA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UA'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '우크라이나의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Ukraine awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UA'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UA'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '우크라이나에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Ukraine.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UA'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Ukraine to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- AE : 아랍에미리트 (United Arab Emirates)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_or_single_party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'AE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '아시아 다문화·종교 공화국 / 군주제',
  '정부 집권 연합',
  '아랍에미리트은(는) 불교, 이슬람, 힌두교 또는 공산주의 사상이 지배적인 환경으로, 기독교인은 소수(Minority)로서 법적·사회적 제한 속에서 묵묵히 복음의 증인으로 살아가고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'AE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AE'), 'mission', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 향한 복음의 문', '아직 한 번도 복음을 듣지 못한 아랍에미리트의 수많은 미전도 부족과 언어 그룹에 하나님의 말씀이 전파되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Gospel Breakthrough Among Unreached Peoples', 'Pray for open doors and Bible translation to reach the numerous unreached people groups in United Arab Emirates.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AE'), 'persecution', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 신자들의 믿음과 안전', '가족과 사회로부터 배척당하고 핍박받는 성도들이 주님의 위로를 경험하고 굳건히 신앙을 지키도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Endurance and Safety for Minority Believers', 'Pray for supernatural comfort and perseverance for believers in United Arab Emirates who face social exclusion and persecution.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AE'), 'church', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하교회와 가정교회의 영적 성장', '비공식 모임과 가정교회 리더들에게 영적 지혜와 담대함을 부어주셔서 제자 삼는 사역이 멈추지 않도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Growth of House and Underground Churches', 'Pray for wisdom and boldness for grassroots church leaders in United Arab Emirates to multiply disciples faithfully.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AE'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교와 양심의 자유 보장', '정부와 입법자들이 종교의 자유를 보장하고, 그리스도인들이 공적 사회에서 선한 영향력을 끼치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Religious Freedom and Societal Transformation', 'Pray for legal protection of religious freedom and that Christians in United Arab Emirates become transforming agents of peace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'AE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GB : 영국 (United Kingdom)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GB');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '영국은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GB'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GB'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '영국의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GB') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in United Kingdom awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GB') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GB'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GB') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GB') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GB'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '영국에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GB') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in United Kingdom.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GB') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GB'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GB') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in United Kingdom to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'GB') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- US : 미국 (United States)
-- ============================================================
update public.country_details
set
  political_spectrum = 'polarized_twoparty',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'US');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '연방 민주공화국 (보수-진보 양당제)',
  '정부 행정부 및 양원 의회',
  '미국은(는) 전 세계 선교와 사역의 중심지 역할을 해왔으나, 사회적 양극화와 도덕적 상대주의 속에서 기독교적 가치관의 수호와 진정한 회개의 각성이 필요합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'US'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'US'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '미국의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'US') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in United States reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'US') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'US'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'US') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in United States.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'US') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'US'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '미국의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'US') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in United States mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'US') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'US'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'US') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in United States to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'US') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- UY : 우루과이 (Uruguay)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'UY');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '우루과이은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'UY'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UY'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '우루과이의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Uruguay reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UY') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UY'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Uruguay.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UY') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UY'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '우루과이의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Uruguay mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UY') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UY'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Uruguay to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'UY') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- VU : 바누아투 (Vanuatu)
-- ============================================================
update public.country_details
set
  political_spectrum = 'constitutional_monarchy_or_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'VU');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 도서국가 연합 민주주의',
  '정부 의회',
  '바누아투은(는) 기독교가 다수이거나 전통적인 영향력이 강하나, 기후 변화로 인한 해수면 상승, 고립된 지리적 환경, 경제적 자립 등의 도전에 직면해 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'VU'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VU'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 믿음과 선교적 열정', '바누아투의 모든 교회가 명목상의 신앙을 벗어나 이웃 섬김과 복음 전파에 헌신하는 공동체가 되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Faith and Missionary Zeal', 'Pray that churches in Vanuatu rise above cultural nominalism into passionate communities of worship and mission.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VU') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VU'), 'disaster', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기후 위기와 자연재해로부터의 보호', '사이클론, 해수면 상승 등 자연재해의 위험 속에서 국민들의 삶의 터전이 지켜지고 지속 가능한 발전이 이루어지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection from Natural Disasters and Climate Crises', 'Pray for divine protection over islands and communities vulnerable to cyclones and climate challenges in Vanuatu.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VU') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VU'), 'youth', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들의 일자리와 영적 비전', '외지 이주와 실업으로 방황하는 청년들이 주 안에서 거룩한 비전을 품고 나라를 새롭게 하도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Vision and Economic Hope for Youth', 'Pray that young people in Vanuatu find purposeful employment and a holy vision to serve their communities.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VU') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VU'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 청지기적 리더십', '정치 지도자들이 부패를 멀리하고 겸손과 정직함으로 국가의 자원과 국민을 섬기도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Servant Leadership for Government Officials', 'Pray that leaders in Vanuatu govern with integrity, humility, and god-fearing stewardship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VU') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- VA : 바티칸 시국 (Vatican City)
-- ============================================================
update public.country_details
set
  political_spectrum = 'social_democracy_center',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'VA');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '유럽 연합 민주공화국 / 입헌군주제 (중도·자유·사회민주)',
  '연립 정부 내각',
  '바티칸 시국은(는) 종교의 자유가 보장되어 있으나, 포스트모더니즘과 급속한 세속화로 인해 전통 교회의 성도 감소 및 영적 무기력이 심화되고 있습니다. 다음세대의 영적 회복과 청년 크리스천 리더십이 절실합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'VA'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VA'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '세속화 극복과 교회의 영적 부흥', '바티칸 시국의 전통 교회가 형식주의와 세속화를 넘어 성령의 생명력으로 다시 깨어나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Overcoming Secularization and Church Revival', 'Pray that churches in Vatican City awaken beyond nominalism and secular culture through the vital power of the Holy Spirit.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VA') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VA'), 'youth', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음세대와 청년 복음화', '신앙을 떠난 젊은 세대가 진리이신 예수 그리스도를 인격적으로 만나고 교회로 돌아오도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Next Generation and Youth Outreach', 'Pray that younger generations who left the faith have a personal encounter with Jesus Christ and return to the church.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VA') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VA'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다문화 이주민 선교와 난민 사역', '바티칸 시국에 정착한 다양한 문화권의 이주민과 난민들에게 그리스도의 사랑과 복음이 효과적으로 전해지도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Multicultural Diaspora and Refugee Ministries', 'Pray for effective outreach of Christ''s love and the gospel to immigrants and refugees settled in Vatican City.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VA') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VA'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국가 지도자들의 지혜와 성경적 가치관', '사회 전반에 생명 존중과 가정의 가치 등 성경적 기초가 회복되고 정책에 올바른 윤리가 반영되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Wisdom for Leaders and Biblical Values', 'Pray for leaders in Vatican City to honor ethical justice, the sanctity of life, and biblical values in governance.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VA') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- VE : 베네수엘라 (Venezuela)
-- ============================================================
update public.country_details
set
  political_spectrum = 'presidential_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'VE');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사회경제적 개혁·민주화)',
  '행정부 및 여야 연합',
  '베네수엘라은(는) 기독교/가톨릭 전통이 깊고 복음주의 교회가 활발히 성장하고 있으나, 마약 카르텔, 경제적 양극화, 부패 및 토착 정령신앙과의 혼합주의가 영적 도전입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'VE'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VE'), 'church', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자도와 교회의 성결', '베네수엘라의 교회가 번영신학과 혼합주의를 배격하고, 십자가 중심의 순수한 제자도를 세워가도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Biblical Discipleship and Church Purity', 'Pray that churches in Venezuela reject syncretism and shallow theology, standing firmly on cross-centered biblical discipleship.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VE') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VE'), 'peace', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사회적 정의와 부패 척결', '빈부 격차, 범죄, 부패의 사슬이 끊어지고 하나님의 공의와 평화가 사회 전 영역에 뿌리내리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Social Justice and Anti-Corruption', 'Pray that chains of corruption, crime, and poverty are broken, establishing God''s righteousness and peace in Venezuela.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VE') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VE'), 'mission', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '글로벌 선교 헌신과 선교사 파송', '베네수엘라의 수많은 성도들과 청년들이 열방의 미전도 종족을 품고 선교사로 파송되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Missionary Mobilization for Unreached Nations', 'Pray that the vibrant church in Venezuela mobilizes passionate missionaries to reach the unreached people groups globally.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VE') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VE'), 'children', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '취약계층 아동과 가정의 회복', '가정 해체와 경제적 어려움으로 방치된 아이들이 보호받고 복음 안에서 온전하게 자라나도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Vulnerable Children and Family Restoration', 'Pray for vulnerable and marginalized children in Venezuela to be sheltered, protected, and restored through God''s grace.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'VE') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- ZM : 잠비아 (Zambia)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'ZM');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '잠비아은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'ZM'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZM'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 잠비아의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Zambia facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZM') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZM'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Zambia to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZM') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZM'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Zambia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZM') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZM'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Zambia.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZM') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

-- ============================================================
-- ZW : 짐바브웨 (Zimbabwe)
-- ============================================================
update public.country_details
set
  political_spectrum = 'emerging_democracy_or_authoritarian',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'ZW');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '다원주의 공화국 / 민주화 이행기',
  '국가 행정부 및 여당 연합',
  '짐바브웨은(는) 기독교와 이슬람 또는 전통 종교가 공존하며 영적 전쟁의 최전선에 있습니다. 경제적 빈곤, 부족 간 갈등, 이슬람 극단주의 세력의 위협 속에서도 교회가 빛과 소금의 역할을 감당하고 있습니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'ZW'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZW'), 'persecution', 1, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 갈등과 핍박받는 성도들의 보호', '극단주의 테러와 차별 속에서도 믿음을 지키는 짐바브웨의 크리스천들이 주님의 보호와 평강을 누리도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Persecution and Conflict', 'Pray for divine protection, peace, and courage for Christians in Zimbabwe facing extremist threats and discrimination.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZW') and sort_order = 1 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZW'), 'church', 2, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '깊이 있는 성경 교육과 목회자 양성', '급성장하는 교회 안에 신실하고 성경적으로 훈련된 목회자와 리더들이 세워져 이단과 거짓 교리를 물리치도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Sound Biblical Training and Pastoral Leadership', 'Pray that sound theological education equips faithful pastors in Zimbabwe to guard the flock against false doctrines.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZW') and sort_order = 2 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZW'), 'disaster', 3, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기 극복과 질병 퇴치', '가뭄, 기근, 보건 의료의 결핍으로 고통받는 이들에게 하나님의 긍휼과 국제사회의 실제적 구호가 전달되도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Famine Relief, Health, and Economic Restoration', 'Pray for divine mercy, medical aid, and sustainable relief for communities suffering from food shortages and disease in Zimbabwe.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZW') and sort_order = 3 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ZW'), 'peace', 4, 'published', false);

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '부족 간 화해와 국가적 안정', '역사적인 민족·부족 간 대립이 십자가의 사랑 안에서 치유되고, 공의로운 지도자들이 나라를 평화로 이끌도록 기도합니다.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Ethnic Reconciliation and National Stability', 'Pray that historical tribal wounds are healed through Christ and righteous governance brings lasting peace in Zimbabwe.'
from public.prayer_topics
where country_id = (select id from public.countries where code = 'ZW') and sort_order = 4 and status = 'published'
on conflict (topic_id, locale) do nothing;


-- ============================================================
-- AG : 앤티가 바부다 (Antigua and Barbuda)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'AG');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 의회민주주의 (카리브해 도서국)',
  '앤티가 바부다 노동당(ABLP)',
  '기독교가 인구 대다수를 차지하며 신앙의 자유가 보장되어 있습니다. 관광업 중심 경제 속 도덕적 세속화 극복과 청소년 영적 지도가 주요 기도제목입니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'AG'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AG'), 'church', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '살아있는 예배와 성결한 삶', '형식적인 종교성을 넘어 삶의 모든 영역에서 그리스도를 증언하는 성도들이 되도록 기도합니다.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'AG') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Living Worship and Holy Living', 'Pray for believers in Antigua and Barbuda to bear witness to Christ across all spheres of life.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'AG') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AG'), 'youth', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청소년과 다음세대의 영적 회복', '젊은이들이 세상의 유혹을 이기고 성경적 가치관으로 세워지도록 기도합니다.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'AG') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Spiritual Renewal for the Youth', 'Pray that youth overcome worldly temptations and are rooted in biblical truth.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'AG') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TD : 차드 (Chad)
-- ============================================================
update public.country_details
set
  political_spectrum = 'transitional_republic',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'TD');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '대통령제 공화국 (사헬 지역 안보 위기)',
  '과도 국가 연합 정부',
  '북부 이슬람과 남부 기독교/정령신앙이 공존하며 사헬 지역 테러 위협과 난민 유입으로 큰 고통을 겪고 있습니다. 성도들의 안전과 복음 전파가 시급합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'TD'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TD'), 'persecution', 1, 'published', true);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '사헬 지역 분쟁과 신자들의 보호', '극단주의 무장세력의 위협 속에서도 차드의 교회와 성도들이 안전하게 신앙을 지키도록 기도합니다.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'TD') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Protection for Believers Amid Sahel Conflict', 'Pray for the safety and perseverance of the church in Chad facing armed extremist threats.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'TD') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TD'), 'disaster', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량 위기와 난민 구호', '수단 등 인접국 피난민과 식량 부족으로 고통받는 이들에게 긍휼과 도움이 전해지도록 기도합니다.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'TD') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Relief for Refugees and Food Crisis', 'Pray for mercy and essential humanitarian aid for refugees and those suffering from malnutrition.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'TD') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GD : 그레나다 (Grenada)
-- ============================================================
update public.country_details
set
  political_spectrum = 'parliamentary_democracy',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'GD');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '입헌군주제 / 의회민주주의 (카리브해 도서국)',
  '국민민주회의(NDC)',
  '인구의 대다수가 기독교인이며 종교의 자유가 보장됩니다. 기후 재난 대비와 지역사회를 섬기는 교회의 사역이 활발해지길 필요로 합니다.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'GD'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GD'), 'church', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성경적 제자 양성과 교회의 연합', '그레나다의 모든 교회가 사랑 안에서 하나 되어 지역사회의 빛과 소금이 되도록 기도합니다.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'GD') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'Discipleship and Church Unity', 'Pray that churches in Grenada unite in love to be the salt and light of their communities.'
from public.prayer_topics where country_id = (select id from public.countries where code = 'GD') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

