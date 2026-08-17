-- 0009_prayer_topics_more.sql
-- 30개 핵심 국가 중 누락된 11개국 기도제목 시드 (ko/en)
-- 대상: ET, ER, UZ, KZ, TJ, KG, TM, AZ, GE, AM, LB
-- 콘텐츠는 검증 가능한 일반적 기도제목으로 구성 (SECURITY.md §6)
-- 멱등성: on conflict (topic_id, locale) do nothing

-- ============================================================
-- ET - 에티오피아
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ET'), 'peace', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화와 화해를 위해', '내전과 민족 갈등으로 상처받은 에티오피아에 화해와 평화가 임하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ET') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and reconciliation', 'Pray for reconciliation and peace in Ethiopia, wounded by civil conflict and ethnic tensions.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ET') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ET'), 'mission', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '복음 전파를 위해', '에티오피아의 교회가 복음을 증언하고 다음 세대를 양육하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ET') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the spread of the gospel', 'Pray that the church in Ethiopia witnesses the gospel and disciples the next generation.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ET') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ET'), 'disaster', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '가뭄과 기근을 위해', '반복되는 가뭄과 식량난 속에 있는 에티오피아 국민들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ET') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For drought and famine', 'Pray for the people of Ethiopia facing recurring drought and food insecurity.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ET') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ET'), 'children', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '어린이들을 위해', '빈곤 속 어린이들이 교육과 건강한 성장을 누리도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ET') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For children', 'Pray that children in poverty receive education and healthy growth.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ET') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- ER - 에리트레아
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ER'), 'persecution', 1, 'published', true);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '핍박받는 신자들을 위해', '심한 제한과 감금 속에 있는 에리트레아 신자들의 인내와 안전을 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ER') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For persecuted believers', 'Pray for the endurance and safety of believers in Eritrea under severe restriction and imprisonment.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ER') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ER'), 'refugees', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '탈출한 피난민을 위해', '고국을 떠난 에리트레아 피난민들이 안전과 새 삶을 찾도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ER') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For refugees who fled', 'Pray that Eritrean refugees who left their homeland find safety and a new life.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ER') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ER'), 'peace', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '자유와 평화를 위해', '에리트레아 국민들이 자유와 평화를 누리도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ER') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For freedom and peace', 'Pray that the people of Eritrea enjoy freedom and peace.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ER') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'ER'), 'church', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하 교회를 위해', '은밀하게 모이는 지하 교회의 성도들이 굳건히 서도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ER') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the underground church', 'Pray that believers gathering in secret remain steadfast.' from public.prayer_topics where country_id = (select id from public.countries where code = 'ER') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- UZ - 우즈베키스탄
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UZ'), 'mission', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '복음 문이 열리도록', '우즈베키스탄에서 복음이 확산되고 믿는 이들이 늘어나도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'UZ') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For open doors for the gospel', 'Pray that the gospel spreads and believers multiply in Uzbekistan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'UZ') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UZ'), 'church', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수의 신자들을 위해', '제한 속에서도 예배를 드리는 소수의 신자들이 힘을 얻도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'UZ') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the small body of believers', 'Pray that the few believers who worship under restriction are strengthened.' from public.prayer_topics where country_id = (select id from public.countries where code = 'UZ') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UZ'), 'children', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '다음 세대를 위해', '우즈베키스탄의 젊은 세대가 진리를 만나도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'UZ') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the next generation', 'Pray that the young generation of Uzbekistan encounters the truth.' from public.prayer_topics where country_id = (select id from public.countries where code = 'UZ') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'UZ'), 'peace', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '종교의 자유를 위해', '우즈베키스탄에서 종교의 자유가 확대되도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'UZ') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For religious freedom', 'Pray for greater religious freedom in Uzbekistan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'UZ') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- KZ - 카자흐스탄
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KZ'), 'church', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '교회의 성장을 위해', '카자흐스탄의 교회들이 건강하게 성장하고 지역사회에 선한 영향력을 끼치도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KZ') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For church growth', 'Pray that churches in Kazakhstan grow healthily and bless their communities.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KZ') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KZ'), 'mission', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '중앙아시아 선교를 위해', '카자흐스탄이 중앙아시아 선교의 전진기지가 되도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KZ') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For mission in Central Asia', 'Pray that Kazakhstan becomes a launching pad for mission across Central Asia.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KZ') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KZ'), 'other', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '청년들을 위해', '카자흐스탄의 청년들이 소망과 진리를 찾도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KZ') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the youth', 'Pray that young people in Kazakhstan find hope and truth.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KZ') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KZ'), 'children', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '어린이들과 가정을 위해', '카자흐스탄의 가정과 어린이들이 건강하게 지내도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KZ') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For children and families', 'Pray for the health and well-being of families and children in Kazakhstan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KZ') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TJ - 타지키스탄
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TJ'), 'church', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수의 신자들을 위해', '심한 제한 속에서 믿음을 지키는 타지키스탄 신자들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TJ') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the small number of believers', 'Pray for believers in Tajikistan who keep their faith under severe restriction.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TJ') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TJ'), 'peace', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화와 안정을 위해', '타지키스탄에 평화와 안정이 이어지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TJ') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and stability', 'Pray for continued peace and stability in Tajikistan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TJ') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TJ'), 'mission', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '복음 전파를 위해', '타지키스탄에 복음이 전파될 길이 열리도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TJ') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the spread of the gospel', 'Pray for open ways for the gospel to spread in Tajikistan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TJ') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TJ'), 'refugees', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '이주 노동자를 위해', '해외에서 일하는 타지키스탄 이주 노동자들이 보호받도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TJ') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For migrant workers', 'Pray for the protection of Tajik migrant workers abroad.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TJ') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- KG - 키르기스스탄
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KG'), 'church', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '교회와 신자를 위해', '키르기스스탄의 교회와 신자들이 굳건히 서도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KG') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the church and believers', 'Pray that the church and believers in Kyrgyzstan stand firm.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KG') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KG'), 'mission', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '미전도 종족을 위해', '키르기스스탄의 미전도 종족들에게 복음이 닿도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KG') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For unreached people groups', 'Pray that the gospel reaches unreached people groups in Kyrgyzstan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KG') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KG'), 'disaster', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '자연재해로부터 보호를 위해', '지진과 산사태 등 재해로부터 키르기스스탄이 보호받도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KG') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For protection from disasters', 'Pray that Kyrgyzstan is protected from earthquakes and landslides.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KG') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'KG'), 'peace', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '민족 간 화합을 위해', '키르기스스탄의 민족 간 화합과 평화를 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KG') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For ethnic harmony', 'Pray for harmony and peace among the ethnic groups of Kyrgyzstan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'KG') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- TM - 투르크메니스탄
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TM'), 'persecution', 1, 'published', true);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '핍박받는 신자들을 위해', '통제가 심한 투르크메니스탄에서 신자들이 인내하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TM') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For persecuted believers', 'Pray for the endurance of believers in Turkmenistan under heavy control.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TM') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TM'), 'church', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '지하 교회를 위해', '투르크메니스탄의 지하 교회가 은혜 가운데 모이도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TM') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the underground church', 'Pray that the underground church in Turkmenistan gathers in grace.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TM') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TM'), 'refugees', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '고립된 국민을 위해', '국제사회와 단절된 투르크메니스탄 국민들이 소망을 얻도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TM') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For an isolated nation', 'Pray that the people of isolated Turkmenistan find hope.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TM') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'TM'), 'mission', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '복음 전파를 위해', '투르크메니스탄에 복음이 전해지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TM') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the gospel to reach', 'Pray that the gospel reaches Turkmenistan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'TM') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- AZ - 아제르바이잔
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AZ'), 'peace', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화와 화해를 위해', '나고르노카라바흐 분쟁의 상처를 넘어 아제르바이잔에 화해가 임하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AZ') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and reconciliation', 'Pray for reconciliation in Azerbaijan beyond the wounds of the Nagorno-Karabakh conflict.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AZ') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AZ'), 'refugees', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '실향민을 위해', '분쟁으로 집을 잃은 이들이 회복되도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AZ') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the displaced', 'Pray for the recovery of those who lost their homes to conflict.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AZ') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AZ'), 'church', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '소수의 신자들을 위해', '아제르바이잔의 소수 신자들이 보호받고 성장하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AZ') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the few believers', 'Pray for the protection and growth of the few believers in Azerbaijan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AZ') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AZ'), 'mission', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '복음 전파를 위해', '아제르바이잔에 복음이 전파되도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AZ') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the spread of the gospel', 'Pray for the gospel to spread in Azerbaijan.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AZ') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- GE - 조지아
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GE'), 'church', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '교회의 부흥을 위해', '조지아의 교회가 복음의 본질로 돌아가 부흥하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'GE') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For revival in the church', 'Pray that the church in Georgia returns to the gospel and experiences revival.' from public.prayer_topics where country_id = (select id from public.countries where code = 'GE') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GE'), 'peace', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화와 안정을 위해', '갈등 지역을 안고 있는 조지아에 평화가 임하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'GE') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and stability', 'Pray for peace in Georgia, which carries conflict regions.' from public.prayer_topics where country_id = (select id from public.countries where code = 'GE') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GE'), 'mission', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '복음 전파를 위해', '조지아의 젊은 세대에게 복음이 전해지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'GE') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the gospel to reach the young', 'Pray that the gospel reaches the young generation of Georgia.' from public.prayer_topics where country_id = (select id from public.countries where code = 'GE') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'GE'), 'other', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '국민의 소망을 위해', '어려움 속에서도 조지아 국민들이 소망을 품도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'GE') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the hope of the people', 'Pray that the people of Georgia hold on to hope amid hardship.' from public.prayer_topics where country_id = (select id from public.countries where code = 'GE') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- AM - 아르메니아
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AM'), 'peace', 1, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화와 정의를 위해', '분쟁과 실향의 상처를 안은 아르메니아에 평화와 정의가 임하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AM') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and justice', 'Pray for peace and justice for Armenia, which carries the wounds of conflict and displacement.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AM') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AM'), 'refugees', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '실향민을 위해', '나고르노카라바흐에서 실향한 아르메니아인들이 정착과 회복을 누리도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AM') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the displaced', 'Pray that Armenians displaced from Nagorno-Karabakh find settlement and recovery.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AM') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AM'), 'church', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '교회를 위해', '세계에서 가장 오래된 기독교 국가인 아르메니아의 교회가 살아나도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AM') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the church', 'Pray for the renewal of the church in Armenia, one of the oldest Christian nations.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AM') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'AM'), 'mission', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '선교의 사명을 위해', '아르메니아 교회가 다시 선교의 사명을 감당하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AM') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the mission calling', 'Pray that the Armenian church takes up its mission calling again.' from public.prayer_topics where country_id = (select id from public.countries where code = 'AM') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;

-- ============================================================
-- LB - 레바논
-- ============================================================
insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LB'), 'disaster', 1, 'published', true);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '경제 위기를 위해', '심각한 경제 위기 속에서 살아가는 레바논 국민들을 위해 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LB') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the economic crisis', 'Pray for the people of Lebanon living through a severe economic crisis.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LB') and sort_order = 1 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LB'), 'peace', 2, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '평화와 안정을 위해', '불안정한 정세 속에서 레바논에 평화가 임하도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LB') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For peace and stability', 'Pray for peace in Lebanon amid an unstable situation.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LB') and sort_order = 2 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LB'), 'refugees', 3, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '난민을 품은 나라를 위해', '수많은 난민을 품은 레바논의 부담이 덜어지도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LB') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For a nation hosting refugees', 'Pray that the burden on Lebanon, which hosts many refugees, is lifted.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LB') and sort_order = 3 and status = 'published' on conflict (topic_id, locale) do nothing;

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
values (gen_random_uuid(), (select id from public.countries where code = 'LB'), 'church', 4, 'published', false);
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'ko', '교회의 사역을 위해', '레바논의 교회들이 위기 속에서도 사랑의 사역을 이어가도록 기도합니다.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LB') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
insert into public.prayer_topic_translations (topic_id, locale, title, body)
select id, 'en', 'For the ministry of the church', 'Pray that churches in Lebanon continue their ministry of love through the crisis.' from public.prayer_topics where country_id = (select id from public.countries where code = 'LB') and sort_order = 4 and status = 'published' on conflict (topic_id, locale) do nothing;
