-- 0005_prayer_topics_core.sql
-- 30개 핵심 국가 기도제목 시드 (ko/en). 이미 시드된 수단(SD) 제외
-- 콘텐츠는 검증 가능한 일반적 기도제목으로 구성 (SECURITY.md §6)

-- 기존 시드된 수단 제외
-- 대상: AF, BD, CN, IN, ID, IR, IQ, KP, LA, MM, NP, NG, PK, SO, SY, TR, VN, YE

-- AF - 평화와 안정을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AF'), 'peace', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화와 안정을 위해', '오랜 분쟁으로 고통받는 아프가니스탄에 평화가 임하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AF') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and stability', 'Pray for peace to come to Afghanistan, which has suffered from long conflict.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AF') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

-- AF - 피난민과 실향민을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AF'), 'refugees', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '피난민과 실향민을 위해', '국내외로 피난한 많은 이들이 안전한 삶을 찾도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AF') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For refugees and displaced people', 'Pray that the many displaced find safety and a new life.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AF') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

-- AF - 지하 교회와 신자를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AF'), 'church', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하 교회와 신자를 위해', '제한 속에서도 믿음을 지키는 신자들의 안전과 성장을 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AF') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the underground church and believers', 'Pray for the safety and growth of believers who keep their faith under restriction.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AF') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

-- AF - 어린이들을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AF'), 'children', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '어린이들을 위해', '가난과 분쟁 속 어린이들이 교육과 보호를 받도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AF') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For children', 'Pray that children in poverty and conflict receive education and protection.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AF') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- BD - 소수 기독교 공동체를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BD'), 'church', 5, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 기독교 공동체를 위해', '소수 기독교인들이 평안히 신앙 생활하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'BD') and sort_order = 5 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the minority Christian community', 'Pray for peace for minority Christians in their faith life.' from public.prayer_topics where country_id = (select id from public.countries where code = 'BD') and sort_order = 5 and status = 'published' on conflict (topic_id, locale) do nothing;

-- BD - 홍수 피해 지역을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BD'), 'disaster', 6, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '홍수 피해 지역을 위해', '잦은 자연재해로 어려움을 겪는 이들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'BD') and sort_order = 6 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For flood-affected areas', 'Pray for those struggling from frequent natural disasters.' from public.prayer_topics where country_id = (select id from public.countries where code = 'BD') and sort_order = 6 and status = 'published' on conflict (topic_id, locale) do nothing;

-- BD - 선교 사역을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'BD'), 'mission', 7, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '선교 사역을 위해', '인구 밀집 국가에서 복음이 전해지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'BD') and sort_order = 7 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For mission work', 'Pray that the gospel reaches this densely populated nation.' from public.prayer_topics where country_id = (select id from public.countries where code = 'BD') and sort_order = 7 and status = 'published' on conflict (topic_id, locale) do nothing;

-- CN - 제한 속 신앙의 자유를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CN'), 'persecution', 8, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '제한 속 신앙의 자유를 위해', '신앙의 자유가 제한된 가운데 믿음을 지키는 이들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'CN') and sort_order = 8 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For freedom of faith under restriction', 'Pray for those keeping their faith amid restricted religious freedom.' from public.prayer_topics where country_id = (select id from public.countries where code = 'CN') and sort_order = 8 and status = 'published' on conflict (topic_id, locale) do nothing;

-- CN - 가정 교회와 지도자를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CN'), 'church', 9, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '가정 교회와 지도자를 위해', '가정 교회와 지도자들이 지혜와 지킴을 받도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'CN') and sort_order = 9 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For house churches and leaders', 'Pray for wisdom and protection for house churches and their leaders.' from public.prayer_topics where country_id = (select id from public.countries where code = 'CN') and sort_order = 9 and status = 'published' on conflict (topic_id, locale) do nothing;

-- CN - 미전도 지역을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CN'), 'mission', 10, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 지역을 위해', '아직 복음을 듣지 못한 지역의 사람들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'CN') and sort_order = 10 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For unreached regions', 'Pray for people in regions yet to hear the gospel.' from public.prayer_topics where country_id = (select id from public.countries where code = 'CN') and sort_order = 10 and status = 'published' on conflict (topic_id, locale) do nothing;

-- CN - 빈곤과 재해 취약층을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'CN'), 'disaster', 11, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '빈곤과 재해 취약층을 위해', '빈곤과 재해로 어려움을 겪는 이들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'CN') and sort_order = 11 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the poor and disaster-vulnerable', 'Pray for those facing poverty and disaster.' from public.prayer_topics where country_id = (select id from public.countries where code = 'CN') and sort_order = 11 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IN - 인도 교회의 성장을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IN'), 'church', 12, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '인도 교회의 성장을 위해', '빠르게 성장하는 인도 교회가 건강하게 세워지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IN') and sort_order = 12 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the growth of the Indian church', 'Pray that India''s fast-growing church is built healthily.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IN') and sort_order = 12 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IN - 종교적 긴장 속 안전을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IN'), 'persecution', 13, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교적 긴장 속 안전을 위해', '종교적 긴장이 있는 지역의 신자들의 안전을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IN') and sort_order = 13 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For safety amid religious tension', 'Pray for the safety of believers in areas of religious tension.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IN') and sort_order = 13 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IN - 미전도 종족을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IN'), 'mission', 14, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 위해', '수천 개의 미전도 종족에게 복음이 전해지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IN') and sort_order = 14 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For unreached people groups', 'Pray that the gospel reaches thousands of unreached people groups.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IN') and sort_order = 14 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IN - 가난 속 어린이를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IN'), 'children', 15, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '가난 속 어린이를 위해', '빈곤 속 어린이들이 배움과 보호를 받도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IN') and sort_order = 15 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For children in poverty', 'Pray for education and protection for children in poverty.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IN') and sort_order = 15 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ID - 인도네시아 교회를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ID'), 'church', 16, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '인도네시아 교회를 위해', '다양한 섬에 퍼진 교회가 연합하고 성장하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ID') and sort_order = 16 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the Indonesian church', 'Pray for unity and growth of churches across the islands.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ID') and sort_order = 16 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ID - 종교 자유를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ID'), 'persecution', 17, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교 자유를 위해', '일부 지역에서 어려움을 겪는 기독교인들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ID') and sort_order = 17 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For religious freedom', 'Pray for Christians facing difficulties in some regions.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ID') and sort_order = 17 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ID - 재해 취약 지역을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ID'), 'disaster', 18, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '재해 취약 지역을 위해', '지진과 화산 등 재해가 잦은 지역을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ID') and sort_order = 18 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For disaster-prone areas', 'Pray for areas frequently affected by earthquakes and volcanoes.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ID') and sort_order = 18 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ID - 선교 사역을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ID'), 'mission', 19, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '선교 사역을 위해', '세계 최대 무슬림 국가에 복음이 전해지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ID') and sort_order = 19 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For mission work', 'Pray that the gospel reaches the world''s largest Muslim nation.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ID') and sort_order = 19 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IR - 박해 속 신자들을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IR'), 'persecution', 20, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '박해 속 신자들을 위해', '심한 제한 속에서도 믿음을 지키는 이란 신자들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IR') and sort_order = 20 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For believers under persecution', 'Pray for Iranian believers keeping their faith under severe restriction.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IR') and sort_order = 20 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IR - 성장하는 지하 교회를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IR'), 'church', 21, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성장하는 지하 교회를 위해', '빠르게 성장하는 지하 교회와 지도자들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IR') and sort_order = 21 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the growing underground church', 'Pray for the rapidly growing underground church and its leaders.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IR') and sort_order = 21 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IR - 평화를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IR'), 'peace', 22, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화를 위해', '긴장과 어려움 속에 있는 이란에 평화가 임하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IR') and sort_order = 22 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace', 'Pray for peace in Iran amid tension and hardship.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IR') and sort_order = 22 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IR - 젊은 세대를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IR'), 'other', 23, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '젊은 세대를 위해', '변화를 갈망하는 젊은 세대에게 복음이 닿도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IR') and sort_order = 23 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the younger generation', 'Pray that the gospel reaches a young generation longing for change.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IR') and sort_order = 23 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IQ - 평화와 회복을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IQ'), 'peace', 24, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화와 회복을 위해', '오랜 분쟁 이후 이라크의 회복과 평화를 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IQ') and sort_order = 24 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and restoration', 'Pray for Iraq''s recovery and peace after years of conflict.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IQ') and sort_order = 24 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IQ - 실향민과 피난민을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IQ'), 'refugees', 25, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '실향민과 피난민을 위해', '고향을 떠난 많은 이들이 돌아가거나 안정을 찾도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IQ') and sort_order = 25 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the displaced and refugees', 'Pray that the many who left home can return or find stability.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IQ') and sort_order = 25 and status = 'published' on conflict (topic_id, locale) do nothing;

-- IQ - 고대 기독교 공동체를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'IQ'), 'church', 26, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '고대 기독교 공동체를 위해', '수천 년 역사의 기독교 공동체가 지켜지고 회복되도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IQ') and sort_order = 26 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the ancient Christian community', 'Pray for the preservation and restoration of the millennia-old Christian community.' from public.prayer_topics where country_id = (select id from public.countries where code = 'IQ') and sort_order = 26 and status = 'published' on conflict (topic_id, locale) do nothing;

-- KP - 제한 속 신자들을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KP'), 'persecution', 27, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '제한 속 신자들을 위해', '극심한 제한 속에서 믿음을 지키는 북한 신자들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KP') and sort_order = 27 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For believers under severe restriction', 'Pray for believers in North Korea keeping their faith under extreme restriction.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KP') and sort_order = 27 and status = 'published' on conflict (topic_id, locale) do nothing;

-- KP - 식량난과 어려움을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KP'), 'disaster', 28, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '식량난과 어려움을 위해', '식량난과 경제적 어려움 속 국민들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KP') and sort_order = 28 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For food scarcity and hardship', 'Pray for the people amid food scarcity and economic hardship.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KP') and sort_order = 28 and status = 'published' on conflict (topic_id, locale) do nothing;

-- KP - 복음의 문이 열리도록
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KP'), 'mission', 29, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '복음의 문이 열리도록', '북한에 복음이 전해지고 삶이 변화되도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KP') and sort_order = 29 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the gospel to reach', 'Pray that the gospel reaches North Korea and transforms lives.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KP') and sort_order = 29 and status = 'published' on conflict (topic_id, locale) do nothing;

-- KP - 통일과 평화를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KP'), 'peace', 30, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '통일과 평화를 위해', '한반도의 평화와 화해를 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KP') and sort_order = 30 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and reunification', 'Pray for peace and reconciliation on the Korean Peninsula.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KP') and sort_order = 30 and status = 'published' on conflict (topic_id, locale) do nothing;

-- LA - 소수 기독교인을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LA'), 'church', 31, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 기독교인을 위해', '소수인 기독교인들이 지혜와 안전함을 누리도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LA') and sort_order = 31 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For minority Christians', 'Pray for wisdom and safety for the small Christian community.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LA') and sort_order = 31 and status = 'published' on conflict (topic_id, locale) do nothing;

-- LA - 선교 접근성을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LA'), 'mission', 32, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '선교 접근성을 위해', '복음 전파의 어려움을 딛고 사역이 이어지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LA') and sort_order = 32 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For mission access', 'Pray that ministry continues despite barriers to the gospel.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LA') and sort_order = 32 and status = 'published' on conflict (topic_id, locale) do nothing;

-- LA - 가난 속 어린이를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LA'), 'children', 33, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '가난 속 어린이를 위해', '빈곤과 교육 부족 속 어린이들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LA') and sort_order = 33 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For children in poverty', 'Pray for children facing poverty and lack of education.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LA') and sort_order = 33 and status = 'published' on conflict (topic_id, locale) do nothing;

-- MM - 평화를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MM'), 'peace', 34, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화를 위해', '갈등과 혼란 속 미얀마에 평화가 임하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'MM') and sort_order = 34 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace', 'Pray for peace in Myanmar amid conflict and turmoil.' from public.prayer_topics where country_id = (select id from public.countries where code = 'MM') and sort_order = 34 and status = 'published' on conflict (topic_id, locale) do nothing;

-- MM - 실향민과 난민을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MM'), 'refugees', 35, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '실향민과 난민을 위해', '고향을 떠난 많은 이들이 안전과 보호를 받도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'MM') and sort_order = 35 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the displaced and refugees', 'Pray for safety and protection for the many who fled.' from public.prayer_topics where country_id = (select id from public.countries where code = 'MM') and sort_order = 35 and status = 'published' on conflict (topic_id, locale) do nothing;

-- MM - 교회와 지도자를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'MM'), 'church', 36, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '교회와 지도자를 위해', '어려움 속에서도 사역하는 교회와 지도자들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'MM') and sort_order = 36 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the church and leaders', 'Pray for churches and leaders ministering amid hardship.' from public.prayer_topics where country_id = (select id from public.countries where code = 'MM') and sort_order = 36 and status = 'published' on conflict (topic_id, locale) do nothing;

-- NP - 성장하는 교회를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NP'), 'church', 37, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성장하는 교회를 위해', '제한 속에서도 성장하는 네팔 교회를 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NP') and sort_order = 37 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the growing church', 'Pray for the Nepali church growing despite restrictions.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NP') and sort_order = 37 and status = 'published' on conflict (topic_id, locale) do nothing;

-- NP - 지진 피해 회복을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NP'), 'disaster', 38, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지진 피해 회복을 위해', '지진 등 재해로부터의 회복을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NP') and sort_order = 38 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For recovery from disasters', 'Pray for recovery from earthquakes and other disasters.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NP') and sort_order = 38 and status = 'published' on conflict (topic_id, locale) do nothing;

-- NP - 미전도 지역을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NP'), 'mission', 39, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 지역을 위해', '산악 지역 등 미전도 지역에 복음이 전해지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NP') and sort_order = 39 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For unreached areas', 'Pray that the gospel reaches unreached mountain regions.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NP') and sort_order = 39 and status = 'published' on conflict (topic_id, locale) do nothing;

-- NG - 박해 속 신자들을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NG'), 'persecution', 40, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '박해 속 신자들을 위해', '북부 지역에서 어려움을 겪는 신자들의 안전을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NG') and sort_order = 40 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For believers under persecution', 'Pray for the safety of believers facing hardship in the north.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NG') and sort_order = 40 and status = 'published' on conflict (topic_id, locale) do nothing;

-- NG - 나이지리아 교회를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NG'), 'church', 41, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '나이지리아 교회를 위해', '아프리카 최대 기독교 국가의 교회가 강하게 세워지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NG') and sort_order = 41 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the Nigerian church', 'Pray that the church in Africa''s largest Christian nation is built strong.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NG') and sort_order = 41 and status = 'published' on conflict (topic_id, locale) do nothing;

-- NG - 납치와 가난 속 어린이를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NG'), 'children', 42, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '납치와 가난 속 어린이를 위해', '위험과 빈곤에 노출된 어린이들의 보호를 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NG') and sort_order = 42 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For children in danger and poverty', 'Pray for protection of children exposed to danger and poverty.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NG') and sort_order = 42 and status = 'published' on conflict (topic_id, locale) do nothing;

-- NG - 인도적 위기를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'NG'), 'disaster', 43, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '인도적 위기를 위해', '분쟁과 기근으로 고통받는 이들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NG') and sort_order = 43 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the humanitarian crisis', 'Pray for those suffering from conflict and famine.' from public.prayer_topics where country_id = (select id from public.countries where code = 'NG') and sort_order = 43 and status = 'published' on conflict (topic_id, locale) do nothing;

-- PK - 소수 기독교인을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PK'), 'persecution', 44, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 기독교인을 위해', '차별과 위협 속 기독교인들의 안전을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'PK') and sort_order = 44 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For minority Christians', 'Pray for the safety of Christians amid discrimination and threats.' from public.prayer_topics where country_id = (select id from public.countries where code = 'PK') and sort_order = 44 and status = 'published' on conflict (topic_id, locale) do nothing;

-- PK - 교회 공동체를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PK'), 'church', 45, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '교회 공동체를 위해', '용기 있게 신앙을 지키는 교회 공동체를 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'PK') and sort_order = 45 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the church community', 'Pray for the church community courageously keeping their faith.' from public.prayer_topics where country_id = (select id from public.countries where code = 'PK') and sort_order = 45 and status = 'published' on conflict (topic_id, locale) do nothing;

-- PK - 홍수 피해를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'PK'), 'disaster', 46, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '홍수 피해를 위해', '잦은 홍수로 고통받는 이들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'PK') and sort_order = 46 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For flood victims', 'Pray for those suffering from frequent floods.' from public.prayer_topics where country_id = (select id from public.countries where code = 'PK') and sort_order = 46 and status = 'published' on conflict (topic_id, locale) do nothing;

-- SO - 평화와 회복을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SO'), 'peace', 47, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화와 회복을 위해', '수십 년 분쟁 후 소말리아의 평화와 회복을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SO') and sort_order = 47 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and recovery', 'Pray for Somalia''s peace and recovery after decades of conflict.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SO') and sort_order = 47 and status = 'published' on conflict (topic_id, locale) do nothing;

-- SO - 기근과 가뭄을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SO'), 'disaster', 48, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '기근과 가뭄을 위해', '기근과 가뭄으로 고통받는 이들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SO') and sort_order = 48 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For famine and drought', 'Pray for those suffering from famine and drought.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SO') and sort_order = 48 and status = 'published' on conflict (topic_id, locale) do nothing;

-- SO - 피난민과 실향민을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SO'), 'refugees', 49, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '피난민과 실향민을 위해', '위험을 피해 떠난 많은 이들이 도움을 받도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SO') and sort_order = 49 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For refugees and the displaced', 'Pray that the many who fled danger receive help.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SO') and sort_order = 49 and status = 'published' on conflict (topic_id, locale) do nothing;

-- SO - 소수의 신자들을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SO'), 'church', 50, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수의 신자들을 위해', '어려운 환경 속 믿음을 지키는 소수의 신자들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SO') and sort_order = 50 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the small number of believers', 'Pray for the few believers keeping faith in a difficult environment.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SO') and sort_order = 50 and status = 'published' on conflict (topic_id, locale) do nothing;

-- SY - 평화를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SY'), 'peace', 51, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화를 위해', '오랜 내전 후 시리아의 평화와 회복을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SY') and sort_order = 51 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace', 'Pray for peace and recovery in Syria after years of civil war.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SY') and sort_order = 51 and status = 'published' on conflict (topic_id, locale) do nothing;

-- SY - 난민과 실향민을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SY'), 'refugees', 52, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '난민과 실향민을 위해', '전 세계로 흩어진 시리아 난민들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SY') and sort_order = 52 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For refugees and the displaced', 'Pray for Syrian refugees scattered around the world.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SY') and sort_order = 52 and status = 'published' on conflict (topic_id, locale) do nothing;

-- SY - 고대 기독교 공동체를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SY'), 'church', 53, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '고대 기독교 공동체를 위해', '위기를 겪은 시리아의 기독교 공동체가 회복되도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SY') and sort_order = 53 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the ancient Christian community', 'Pray for the recovery of Syria''s Christian community after crisis.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SY') and sort_order = 53 and status = 'published' on conflict (topic_id, locale) do nothing;

-- SY - 인도적 지원을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'SY'), 'disaster', 54, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '인도적 지원을 위해', '필요한 인도적 지원이 전달되도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SY') and sort_order = 54 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For humanitarian aid', 'Pray that needed humanitarian aid reaches those in need.' from public.prayer_topics where country_id = (select id from public.countries where code = 'SY') and sort_order = 54 and status = 'published' on conflict (topic_id, locale) do nothing;

-- TR - 소수 기독교인을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TR'), 'church', 55, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 기독교인을 위해', '소수인 기독교인들이 자유롭게 신앙 생활하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TR') and sort_order = 55 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For minority Christians', 'Pray for the minority Christians to live their faith freely.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TR') and sort_order = 55 and status = 'published' on conflict (topic_id, locale) do nothing;

-- TR - 지진 피해자를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TR'), 'disaster', 56, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지진 피해자를 위해', '대지진 피해 지역의 회복을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TR') and sort_order = 56 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For earthquake victims', 'Pray for recovery in areas hit by major earthquakes.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TR') and sort_order = 56 and status = 'published' on conflict (topic_id, locale) do nothing;

-- TR - 선교 사역을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TR'), 'mission', 57, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '선교 사역을 위해', '이슬람 국가 튀르키예에 복음이 전해지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TR') and sort_order = 57 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For mission work', 'Pray that the gospel reaches Türkiye, a Muslim nation.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TR') and sort_order = 57 and status = 'published' on conflict (topic_id, locale) do nothing;

-- VN - 성장하는 교회를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VN'), 'church', 58, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '성장하는 교회를 위해', '제한 속에서도 성장하는 교회를 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'VN') and sort_order = 58 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the growing church', 'Pray for churches growing despite restrictions.' from public.prayer_topics where country_id = (select id from public.countries where code = 'VN') and sort_order = 58 and status = 'published' on conflict (topic_id, locale) do nothing;

-- VN - 소수 민족 신자들을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VN'), 'persecution', 59, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수 민족 신자들을 위해', '고지대 소수 민족 신자들의 안전을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'VN') and sort_order = 59 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For ethnic minority believers', 'Pray for the safety of believers among highland minorities.' from public.prayer_topics where country_id = (select id from public.countries where code = 'VN') and sort_order = 59 and status = 'published' on conflict (topic_id, locale) do nothing;

-- VN - 선교 접근을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'VN'), 'mission', 60, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '선교 접근을 위해', '복음 전파의 제한 속에서도 사역이 이어지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'VN') and sort_order = 60 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For mission access', 'Pray that ministry continues despite limits on the gospel.' from public.prayer_topics where country_id = (select id from public.countries where code = 'VN') and sort_order = 60 and status = 'published' on conflict (topic_id, locale) do nothing;

-- YE - 인도적 위기를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'YE'), 'disaster', 61, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '인도적 위기를 위해', '세계 최악의 인도적 위기 중 하나인 예멘을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'YE') and sort_order = 61 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the humanitarian crisis', 'Pray for Yemen amid one of the world''s worst humanitarian crises.' from public.prayer_topics where country_id = (select id from public.countries where code = 'YE') and sort_order = 61 and status = 'published' on conflict (topic_id, locale) do nothing;

-- YE - 평화를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'YE'), 'peace', 62, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화를 위해', '오랜 내전 속 예멘에 평화가 임하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'YE') and sort_order = 62 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace', 'Pray for peace in Yemen amid years of civil war.' from public.prayer_topics where country_id = (select id from public.countries where code = 'YE') and sort_order = 62 and status = 'published' on conflict (topic_id, locale) do nothing;

-- YE - 소수의 신자들을 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'YE'), 'church', 63, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수의 신자들을 위해', '극히 소수인 예멘 신자들의 안전을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'YE') and sort_order = 63 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the very few believers', 'Pray for the safety of Yemen''s very small number of believers.' from public.prayer_topics where country_id = (select id from public.countries where code = 'YE') and sort_order = 63 and status = 'published' on conflict (topic_id, locale) do nothing;

-- YE - 영양실조 어린이를 위해
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'YE'), 'children', 64, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '영양실조 어린이를 위해', '영양실조와 질병으로 고통받는 어린이들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'YE') and sort_order = 64 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For malnourished children', 'Pray for children suffering from malnutrition and disease.' from public.prayer_topics where country_id = (select id from public.countries where code = 'YE') and sort_order = 64 and status = 'published' on conflict (topic_id, locale) do nothing;

-- 총 64개 기도제목 생성