-- 0019_priority_countries_prayer_topics.sql
-- is_priority 30개국 가운데 기도제목이 하나도 없는 10개국 (ko/en, 국가별 4개)
-- 대상: CD, EG, KH, LK, MY, PH, RU, TH, TZ, UG
--
-- 전부 draft로 넣는다 (SECURITY.md §6: 초안 → 검토 → 게시).
-- 게시는 supabase/drafts/publish_prayer_topics.sql 참고.
-- id를 내용의 위치(국가+순번)로 고정해 다시 실행해도 중복이 생기지 않는다.

create temporary table new_topics (
  code text, sort_order int, category text,
  title_ko text, body_ko text, title_en text, body_en text
) on commit drop;

insert into new_topics values
('CD', 1, 'peace', '동부 지역의 평화를 위해', '오랜 무력 충돌이 이어진 콩고민주공화국 동부에 총성이 멈추고, 주민들이 두려움 없이 살아가도록 기도합니다.', 'For peace in the east', 'Pray that the fighting that has long troubled the eastern Democratic Republic of the Congo ends and people can live without fear.'),
('CD', 2, 'refugees', '집을 떠난 피란민을 위해', '분쟁으로 집을 떠난 많은 가정이 안전한 거처와 음식, 치료를 얻고 고향으로 돌아갈 수 있도록 기도합니다.', 'For displaced families', 'Pray that the many families driven from their homes by conflict find shelter, food and medical care, and can one day return.'),
('CD', 3, 'children', '일터가 아닌 학교로', '광산과 분쟁 지역에서 일하거나 이용당하는 아이들이 보호받고 배움의 기회를 얻도록 기도합니다.', 'For children to be in school', 'Pray that children who work in mines or are exploited in conflict areas are protected and given the chance to learn.'),
('CD', 4, 'church', '화해를 이루는 교회', '콩고민주공화국의 교회들이 상처 입은 이웃을 돌보고 민족 사이의 화해를 이끌도록 기도합니다.', 'For a reconciling church', 'Pray that churches care for wounded neighbours and lead the way in reconciliation between communities.'),

('EG', 1, 'church', '이집트 교회를 위해', '초대교회 때부터 이어져 온 콥트 교회와 이집트의 모든 교회가 믿음 안에 굳게 서고 이웃을 섬기도록 기도합니다.', 'For the church in Egypt', 'Pray that the Coptic church, with roots in the earliest centuries, and all churches in Egypt stand firm in faith and serve their neighbours.'),
('EG', 2, 'persecution', '차별받는 신자들을 위해', '신앙 때문에 차별이나 위협을 겪는 그리스도인들이 법의 공정한 보호를 받고 담대함을 잃지 않도록 기도합니다.', 'For believers facing discrimination', 'Pray that Christians who face discrimination or threats for their faith receive equal protection under the law and do not lose courage.'),
('EG', 3, 'refugees', '이집트로 피란 온 이웃을 위해', '수단을 비롯한 여러 나라에서 전쟁을 피해 온 사람들이 안전과 일자리, 따뜻한 환대를 만나도록 기도합니다.', 'For those seeking refuge in Egypt', 'Pray that people who have fled war in Sudan and elsewhere find safety, work and a warm welcome.'),
('EG', 4, 'other', '생계의 짐을 진 가정을 위해', '물가와 일자리 문제로 어려움을 겪는 가정에 필요한 것이 채워지고 청년들에게 일할 길이 열리도록 기도합니다.', 'For families under economic strain', 'Pray for provision for families struggling with prices and employment, and for young people to find meaningful work.'),

('KH', 1, 'peace', '세대를 넘은 상처의 회복', '크메르루주 시기의 학살이 남긴 상처가 치유되고, 다음 세대가 신뢰와 평화 위에 나라를 세우도록 기도합니다.', 'For healing across generations', 'Pray for healing of the wounds left by the Khmer Rouge genocide, and for a new generation to build on trust and peace.'),
('KH', 2, 'church', '자라나는 교회를 위해', '모진 시기를 지나 다시 일어선 캄보디아 교회에 말씀으로 잘 준비된 현지 목회자와 지도자가 세워지도록 기도합니다.', 'For a growing church', 'Pray that the Cambodian church, rebuilt after years of devastation, is served by local pastors and leaders grounded in Scripture.'),
('KH', 3, 'children', '착취의 위험에 놓인 이들을 위해', '빈곤 때문에 인신매매와 착취의 위험에 놓인 아이들과 청년들이 보호받고 회복되도록 기도합니다.', 'For those at risk of exploitation', 'Pray that children and young people made vulnerable to trafficking and exploitation by poverty are protected and restored.'),
('KH', 4, 'mission', '복음을 처음 듣는 이들을 위해', '불교가 대다수인 캄보디아의 마을마다 예수 그리스도의 복음이 사랑의 삶과 함께 전해지도록 기도합니다.', 'For those yet to hear the gospel', 'Pray that the gospel is shared through lives of love in the villages of this majority-Buddhist nation.'),

('LK', 1, 'peace', '내전 이후의 화해를 위해', '26년 내전의 상처가 진실과 정의 안에서 치유되고, 싱할라인과 타밀인이 서로를 신뢰하게 되도록 기도합니다.', 'For reconciliation after civil war', 'Pray that the wounds of a 26-year civil war are healed through truth and justice, and that Sinhalese and Tamil communities learn to trust one another.'),
('LK', 2, 'church', '위로가 필요한 교회를 위해', '2019년 부활절 테러로 가족을 잃은 이들을 위로하시고, 교회가 두려움 대신 용서와 소망을 증언하도록 기도합니다.', 'For a church in need of comfort', 'Pray for comfort for those bereaved by the 2019 Easter bombings, and that the church bears witness to forgiveness and hope.'),
('LK', 3, 'other', '경제 회복을 위해', '2022년 경제 위기 이후 여전히 힘겨운 가정들이 다시 일어서고, 지도자들이 정직하게 나라를 이끌도록 기도합니다.', 'For economic recovery', 'Pray that families still struggling after the 2022 economic crisis can recover, and that leaders govern with honesty.'),
('LK', 4, 'disaster', '홍수와 산사태의 피해자를 위해', '계절풍과 폭풍이 몰고 오는 홍수와 산사태로 삶의 터전을 잃은 이들이 도움과 회복을 얻도록 기도합니다.', 'For those affected by floods and landslides', 'Pray that people who lose homes and livelihoods to monsoon floods, storms and landslides receive help and are restored.'),

('MY', 1, 'persecution', '신앙의 자유를 위해', '누구나 자기 양심에 따라 믿고 예배할 수 있도록, 특히 신앙을 드러내기 어려운 이들에게 용기와 보호가 있도록 기도합니다.', 'For freedom of faith', 'Pray that everyone may believe and worship according to conscience, and for courage and protection for those who cannot profess their faith openly.'),
('MY', 2, 'church', '동서 말레이시아의 교회를 위해', '그리스도인이 많은 사바와 사라왁의 교회와 서말레이시아의 교회가 하나 되어 나라를 섬기도록 기도합니다.', 'For churches in east and west', 'Pray that churches in Sabah and Sarawak, where many Christians live, and in Peninsular Malaysia serve the nation in unity.'),
('MY', 3, 'peace', '여러 민족의 화합을 위해', '말레이계, 중국계, 인도계와 여러 원주민이 서로를 존중하며 함께 살아가도록 기도합니다.', 'For harmony among peoples', 'Pray that Malay, Chinese, Indian and Indigenous communities live together with mutual respect.'),
('MY', 4, 'refugees', '난민과 이주노동자를 위해', '로힝야를 비롯한 난민과 이주노동자들이 안전하게 머물며 정당한 대우와 치료, 교육을 받도록 기도합니다.', 'For refugees and migrant workers', 'Pray that Rohingya and other refugees, and migrant workers, live in safety with fair treatment, health care and education.'),

('PH', 1, 'disaster', '재난을 겪는 이웃을 위해', '해마다 태풍과 지진, 화산 활동을 겪는 필리핀 사람들을 보호하시고, 피해 지역이 속히 복구되도록 기도합니다.', 'For communities facing disaster', 'Pray for protection for the people of the Philippines, who face typhoons, earthquakes and volcanic activity, and for swift recovery where harm is done.'),
('PH', 2, 'peace', '민다나오의 평화를 위해', '오랜 분쟁을 겪은 민다나오에서 평화 협정이 열매를 맺고 무슬림과 그리스도인이 이웃으로 살아가도록 기도합니다.', 'For peace in Mindanao', 'Pray that peace agreements bear fruit in Mindanao after long conflict, and that Muslims and Christians live as good neighbours.'),
('PH', 3, 'children', '가난 속의 아이들을 위해', '빈곤과 온라인 착취의 위험에 놓인 아이들이 안전한 가정과 배움의 자리에서 자라도록 기도합니다.', 'For children in poverty', 'Pray that children at risk from poverty and online exploitation grow up in safe homes with access to education.'),
('PH', 4, 'mission', '세계로 흩어진 필리핀 성도를 위해', '해외에서 일하는 필리핀 그리스도인들이 외로움 속에서도 보호받고, 있는 곳에서 복음을 전하도록 기도합니다.', 'For Filipino believers around the world', 'Pray that Filipino Christians working overseas are protected in their loneliness and share the gospel wherever they are.'),

('RU', 1, 'peace', '전쟁이 끝나도록', '러시아와 우크라이나의 전쟁이 멈추고 정의로운 평화가 세워지도록, 지도자들의 마음이 돌이켜지도록 기도합니다.', 'For an end to war', 'Pray for an end to the war between Russia and Ukraine, for a just peace, and for the hearts of leaders to be turned.'),
('RU', 2, 'church', '진리 위에 서는 교회', '러시아의 여러 교회가 권력보다 복음에 충실하며, 슬퍼하는 이들과 함께 울고 화해를 말하도록 기도합니다.', 'For a church that stands on truth', 'Pray that churches in Russia are faithful to the gospel above power, mourn with those who mourn and speak of reconciliation.'),
('RU', 3, 'persecution', '제약받는 신앙 공동체를 위해', '2016년 이후 강화된 선교 활동 규제 속에서 소수 교회와 신자들이 지혜와 담대함을 얻도록 기도합니다.', 'For restricted faith communities', 'Pray for wisdom and boldness for minority churches and believers under the tighter limits on missionary activity in force since 2016.'),
('RU', 4, 'other', '가족을 잃은 이들을 위해', '전쟁과 사회적 고통으로 가족을 잃거나 떨어져 지내는 이들에게 하나님의 위로가 임하도록 기도합니다.', 'For grieving families', 'Pray for God''s comfort for those who have lost loved ones, or are separated from them, through war and hardship.'),

('TH', 1, 'mission', '복음이 태국의 마음에 닿도록', '불교가 대다수이고 그리스도인이 소수인 태국에서 복음이 태국 사람의 언어와 삶으로 전해지도록 기도합니다.', 'For the gospel to reach Thai hearts', 'Pray that the gospel is shared in ways that speak to Thai language and life, in a majority-Buddhist nation where Christians are few.'),
('TH', 2, 'peace', '남부와 국경의 평화를 위해', '무력 충돌을 겪어 온 최남단 지역과 국경 지역 주민들에게 대화와 안전, 지속되는 평화가 있도록 기도합니다.', 'For peace in the south and on the borders', 'Pray for dialogue, safety and lasting peace for people in the southernmost provinces and border areas affected by conflict.'),
('TH', 3, 'refugees', '미얀마에서 온 피란민을 위해', '국경의 난민촌과 도시에서 지내는 미얀마 출신 피란민들이 보호와 교육, 앞날의 소망을 얻도록 기도합니다.', 'For refugees from Myanmar', 'Pray that people from Myanmar living in border camps and cities find protection, education and hope for the future.'),
('TH', 4, 'children', '착취의 위험에 놓인 이들을 위해', '인신매매와 성 착취의 위험에 놓인 아이들과 여성들이 구출되고 존엄을 회복하도록 기도합니다.', 'For those at risk of exploitation', 'Pray that children and women at risk of trafficking and sexual exploitation are rescued and their dignity restored.'),

('TZ', 1, 'peace', '정의로운 정치와 화합을 위해', '정치적 갈등이 폭력이 아닌 대화로 풀리고, 지도자들이 모든 국민의 목소리를 공정하게 듣도록 기도합니다.', 'For just governance and unity', 'Pray that political disputes are resolved through dialogue rather than violence, and that leaders listen fairly to all citizens.'),
('TZ', 2, 'church', '말씀에 뿌리내린 교회', '탄자니아의 교회들이 말씀에 깊이 뿌리내리고, 지역 사회의 가난하고 약한 이들을 섬기도록 기도합니다.', 'For a church rooted in the Word', 'Pray that churches in Tanzania are deeply rooted in Scripture and serve the poor and vulnerable in their communities.'),
('TZ', 3, 'mission', '잔지바르와 해안 지역을 위해', '무슬림이 많은 잔지바르와 해안 지역에서 그리스도인들이 좋은 이웃으로 살며 복음을 전하도록 기도합니다.', 'For Zanzibar and the coast', 'Pray that Christians in Zanzibar and the coastal regions, where many are Muslim, live as good neighbours and share the gospel.'),
('TZ', 4, 'children', '소녀들의 배움을 위해', '조혼과 빈곤으로 학업을 멈추는 소녀들이 줄어들고, 모든 아이가 끝까지 배울 수 있도록 기도합니다.', 'For girls to stay in school', 'Pray that fewer girls leave school because of early marriage and poverty, and that every child can complete their education.'),

('UG', 1, 'refugees', '난민을 품은 나라를 위해', '아프리카에서 가장 많은 난민을 받아들인 나라 가운데 하나인 우간다에 필요한 지원이 이어지고, 난민들이 새 삶을 세우도록 기도합니다.', 'For a nation hosting refugees', 'Pray for continued support for Uganda, one of the largest refugee-hosting countries in Africa, and for refugees to rebuild their lives.'),
('UG', 2, 'children', '젊은 세대를 위해', '인구의 다수를 이루는 어린이와 청년들이 좋은 교육과 일자리를 얻고 믿음 안에서 자라도록 기도합니다.', 'For a young generation', 'Pray that children and young people, who make up most of the population, receive good education and work and grow in faith.'),
('UG', 3, 'church', '삶으로 드러나는 믿음', '그리스도인이 많은 우간다에서 교회가 정직과 섬김으로 사회의 부패와 불의를 이겨 내도록 기도합니다.', 'For faith lived out', 'Pray that the church in this largely Christian nation overcomes corruption and injustice through integrity and service.'),
('UG', 4, 'other', '질병과 싸우는 이들을 위해', '말라리아와 HIV 등 질병과 싸우는 환자와 가족, 의료진에게 치료와 힘, 충분한 지원이 있도록 기도합니다.', 'For those fighting disease', 'Pray for healing, strength and adequate support for patients, families and health workers facing malaria, HIV and other diseases.');

insert into public.prayer_topics (id, country_id, category, sort_order, status, is_urgent)
select md5('pfw-0019-' || n.code || '-' || n.sort_order)::uuid, c.id, n.category, n.sort_order, 'draft', false
from new_topics n
join public.countries c on c.code = n.code
on conflict (id) do nothing;

insert into public.prayer_topic_translations (topic_id, locale, title, body)
select md5('pfw-0019-' || n.code || '-' || n.sort_order)::uuid, l.locale,
       case l.locale when 'ko' then n.title_ko else n.title_en end,
       case l.locale when 'ko' then n.body_ko else n.body_en end
from new_topics n
cross join (values ('ko'), ('en')) as l(locale)
on conflict (topic_id, locale) do nothing;
