-- 0014_religions_and_political_spectrum.sql
-- 종교 세부 교파(개신교, 가톨릭, 정교회 등) 및 정치 성향/체제 메타데이터 확장

-- 1. religions 테이블에 세부 교파 및 상위 그룹 추가
insert into public.religions (code, sort_order) values
  ('protestant',       11), -- 개신교 (복음주의/오순절/장로교 등)
  ('catholic',         12), -- 로마 가톨릭
  ('orthodox',         13), -- 동방 정교회 / 오리엔탈 정교회
  ('anglican',         14), -- 성공회
  ('sunni_islam',      21), -- 수니파 이슬람
  ('shia_islam',       22), -- 시아파 이슬람
  ('theravada_buddhism', 41), -- 상좌부 불교
  ('mahayana_buddhism',  42), -- 대승 불교
  ('tibetan_buddhism',   43), -- 티베트 불교
  ('folk_religion',    51)  -- 토착 신앙 / 샤머니즘
on conflict (code) do nothing;

-- 2. country_details에 정치 지형 및 종교 자유 상세 컬럼 추가 (null-safe)
alter table public.country_details add column if not exists political_spectrum text; -- 'conservative' | 'progressive' | 'center' | 'authoritarian' | 'theocracy' | 'military' 등
alter table public.country_details add column if not exists ruling_party text;        -- 집권당 / 집권 세력 명칭
alter table public.country_details add column if not exists religious_freedom_summary text; -- 종교 자유 및 박해 상황 요약

-- 3. country_detail_translations 다국어 지원 컬럼
alter table public.country_detail_translations add column if not exists ruling_party_name text;
alter table public.country_detail_translations add column if not exists political_spectrum_label text;
alter table public.country_detail_translations add column if not exists religious_freedom_note text;

-- 4. 주요 국가 세부 종교(기독교 교파 분리) 및 정치 지형 시드 보강
-- 출처: Pew Research & Operation World 2026
insert into public.sources (name, organization, url, reference_year, verified_at)
values ('Operation World & Pew Forum', 'Global Research', 'https://operationworld.org', 2026, now())
on conflict (name) do nothing;

-- 한국 (KR)
update public.country_details
set
  political_spectrum = 'conservative_liberal_polarized',
  ruling_party = 'People Power Party / Democratic Party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'KR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '민주공화국 (보수-진보 양당 경쟁 체제)',
  '국민의힘 / 더불어민주당 (여소야대/양당 대립 구도)',
  '헌법상 종교의 자유가 완전 보장되며, 전 세계 2위권의 선교사 파송국. 다음세대 복음화 및 세속화 극복이 주요 기도제목.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'KR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

-- 미국 (US)
update public.country_details
set
  political_spectrum = 'polarized_twoparty',
  ruling_party = 'Republican / Democratic Party',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'US');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '연방 공화국 (보수-자유/진보 양당제)',
  '공화당(보수/전통) vs 민주당(진보/자유주의)',
  '종교의 자유가 보장되나 문화적·정치적 양극화와 세속화 심화. 성경적 가치 회복과 영적 각성을 위한 중보 필요.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'US'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

-- 중국 (CN)
update public.country_details
set
  political_spectrum = 'authoritarian_communist',
  ruling_party = 'Chinese Communist Party (CCP)',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'CN');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '일당 독재 권위주의 (공산주의·국가주의)',
  '중국공산당 (총서기 집권)',
  '종교사무조례를 통한 강력한 종교 통제(종교 중국화 정책). 삼자애국교회 외 지하 가정교회에 대한 감시와 탄압 심화.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'CN'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

-- 이란 (IR)
update public.country_details
set
  political_spectrum = 'theocracy_islamic_fundamentalist',
  ruling_party = 'Islamic Theocracy (Supreme Leader & Guardian Council)',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'IR');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '이슬람 신정 체제 (강경 원리주의 보수)',
  '최고지도자 및 이슬람 혁명수비대(IRGC)',
  '이슬람에서 기독교로의 개종을 엄벌(사형/장기 구금). 극심한 박해 속에서도 전 세계에서 가장 빠르게 성장하는 지하교회 운동 중 하나.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'IR'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

-- 인도 (IN)
update public.country_details
set
  political_spectrum = 'hindu_nationalist_conservative',
  ruling_party = 'Bharatiya Janata Party (BJP)',
  published_at = coalesce(published_at, now())
where country_id = (select id from public.countries where code = 'IN');

insert into public.country_detail_translations (detail_id, locale, political_spectrum_label, ruling_party_name, religious_freedom_note)
select
  d.id,
  'ko',
  '연방 의원내각제 (힌두 민족주의 우파 집권)',
  '인도인민당 (BJP, 모디 총리)',
  '다수 주에서 개종금지법(Anti-Conversion Law) 시행. 힌두 극단주의자들에 의한 기독교 공동체 및 목회자 폭력/탄압 지속.'
from public.country_details d
join public.countries c on c.id = d.country_id
where c.code = 'IN'
on conflict (detail_id, locale) do update set
  political_spectrum_label = excluded.political_spectrum_label,
  ruling_party_name = excluded.ruling_party_name,
  religious_freedom_note = excluded.religious_freedom_note;

-- 5. 세부 종교 데이터 예시 (한국/미국/필리핀 등 개신교/가톨릭 분리 반영)
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values
  -- 한국: 개신교 19.7%, 가톨릭 7.9%
  ((select id from public.countries where code = 'KR'), (select id from public.religions where code = 'protestant'), 19.7, (select id from public.sources where name = 'Operation World & Pew Forum'), 2026, now()),
  ((select id from public.countries where code = 'KR'), (select id from public.religions where code = 'catholic'), 7.9, (select id from public.sources where name = 'Operation World & Pew Forum'), 2026, now()),
  -- 미국: 개신교 46.5%, 가톨릭 20.8%
  ((select id from public.countries where code = 'US'), (select id from public.religions where code = 'protestant'), 46.5, (select id from public.sources where name = 'Operation World & Pew Forum'), 2026, now()),
  ((select id from public.countries where code = 'US'), (select id from public.religions where code = 'catholic'), 20.8, (select id from public.sources where name = 'Operation World & Pew Forum'), 2026, now())
on conflict do nothing;
