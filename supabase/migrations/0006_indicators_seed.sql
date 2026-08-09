-- 0006_indicators_seed.sql
-- 18개 핵심 국가 종교·선교·박해 지표 시드
-- 출처: Open Doors WWL 2026 / Joshua Project / Pew Research (운영 검증 필요, SECURITY.md §6)

-- 출처 등록 (name unique 제약 추가 후)
create unique index if not exists sources_name_uidx on public.sources (name);

insert into public.sources (name, organization, url, reference_year, verified_at) values
  ('World Watch List 2026', 'Open Doors', 'https://www.opendoors.org', 2026, now()),
  ('Joshua Project', 'Joshua Project', 'https://joshuaproject.net', 2024, now()),
  ('Pew Research Center', 'Pew Research', 'https://www.pewresearch.org', 2020, now())
on conflict (name) do nothing;

-- AF
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'AF'), (select id from public.religions where code = 'islam'), 99.7,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'AF'), (select id from public.religions where code = 'non_religious'), 0.1,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'AF'), (select id from public.religions where code = 'other'), 0.2,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'AF'), 40, 0.02, 'partial', 'closed',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'AF'), 5, 'extreme', 'very_high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- BD
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'BD'), (select id from public.religions where code = 'islam'), 91,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'BD'), (select id from public.religions where code = 'hinduism'), 8,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'BD'), (select id from public.religions where code = 'buddhism'), 0.6,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'BD'), (select id from public.religions where code = 'christianity'), 0.4,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'BD'), 15, 1.5, 'full', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'BD'), 18, 'very_high', 'high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- CN
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'CN'), (select id from public.religions where code = 'non_religious'), 52,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'CN'), (select id from public.religions where code = 'buddhism'), 18,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'CN'), (select id from public.religions where code = 'christianity'), 5,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'CN'), (select id from public.religions where code = 'islam'), 2,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'CN'), 120, 8, 'full', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'CN'), 29, 'very_high', 'very_high', 'high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- IN
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IN'), (select id from public.religions where code = 'hinduism'), 80,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IN'), (select id from public.religions where code = 'islam'), 14,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IN'), (select id from public.religions where code = 'christianity'), 2.3,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IN'), (select id from public.religions where code = 'buddhism'), 0.8,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IN'), 2500, 4, 'full', 'open',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IN'), 11, 'very_high', 'high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- ID
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'ID'), (select id from public.religions where code = 'islam'), 87,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'ID'), (select id from public.religions where code = 'christianity'), 10,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'ID'), (select id from public.religions where code = 'hinduism'), 1.7,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'ID'), 350, 12, 'full', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'ID'), 41, 'high', 'high', 'high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- IR
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IR'), (select id from public.religions where code = 'islam'), 99,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IR'), (select id from public.religions where code = 'christianity'), 0.4,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IR'), (select id from public.religions where code = 'other'), 0.6,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IR'), 30, 0.5, 'full', 'closed',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IR'), 3, 'extreme', 'very_high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- IQ
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IQ'), (select id from public.religions where code = 'islam'), 97,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IQ'), (select id from public.religions where code = 'christianity'), 0.7,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IQ'), (select id from public.religions where code = 'other'), 2.3,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IQ'), 8, 0.8, 'full', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'IQ'), 22, 'very_high', 'high', 'high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- KP
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'KP'), (select id from public.religions where code = 'non_religious'), 71,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'KP'), (select id from public.religions where code = 'buddhism'), 13,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'KP'), (select id from public.religions where code = 'christianity'), 2,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'KP'), (select id from public.religions where code = 'traditional'), 13,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'KP'), 25, 3, 'full', 'closed',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'KP'), 1, 'extreme', 'very_high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- LA
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'LA'), (select id from public.religions where code = 'buddhism'), 64,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'LA'), (select id from public.religions where code = 'traditional'), 31,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'LA'), (select id from public.religions where code = 'christianity'), 2,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'LA'), 50, 3, 'partial', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'LA'), 35, 'high', 'high', 'moderate',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- MM
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'MM'), (select id from public.religions where code = 'buddhism'), 88,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'MM'), (select id from public.religions where code = 'christianity'), 6,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'MM'), (select id from public.religions where code = 'islam'), 4,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'MM'), (select id from public.religions where code = 'traditional'), 1,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'MM'), 80, 7, 'partial', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'MM'), 17, 'very_high', 'very_high', 'high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- NP
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NP'), (select id from public.religions where code = 'hinduism'), 81,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NP'), (select id from public.religions where code = 'buddhism'), 9,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NP'), (select id from public.religions where code = 'islam'), 4,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NP'), (select id from public.religions where code = 'christianity'), 1.4,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NP'), 100, 2, 'partial', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NP'), 20, 'high', 'high', 'high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- NG
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NG'), (select id from public.religions where code = 'islam'), 49,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NG'), (select id from public.religions where code = 'christianity'), 46,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NG'), (select id from public.religions where code = 'traditional'), 4,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NG'), 200, 40, 'full', 'open',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'NG'), 6, 'extreme', 'high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- PK
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'PK'), (select id from public.religions where code = 'islam'), 96,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'PK'), (select id from public.religions where code = 'christianity'), 1.6,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'PK'), (select id from public.religions where code = 'hinduism'), 1.6,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'PK'), 150, 1.5, 'full', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'PK'), 7, 'extreme', 'very_high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- SO
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SO'), (select id from public.religions where code = 'islam'), 100,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SO'), 10, 0.01, 'none', 'closed',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SO'), 12, 'very_high', 'very_high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- SD
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SD'), (select id from public.religions where code = 'islam'), 91,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SD'), (select id from public.religions where code = 'christianity'), 6,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SD'), (select id from public.religions where code = 'traditional'), 2,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SD'), 30, 5, 'partial', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SD'), 8, 'extreme', 'very_high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- SY
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SY'), (select id from public.religions where code = 'islam'), 87,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SY'), (select id from public.religions where code = 'christianity'), 10,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SY'), (select id from public.religions where code = 'other'), 3,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SY'), 20, 4, 'full', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'SY'), 15, 'very_high', 'very_high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- TR
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'TR'), (select id from public.religions where code = 'islam'), 99,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'TR'), (select id from public.religions where code = 'christianity'), 0.2,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'TR'), 60, 0.3, 'full', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'TR'), 30, 'high', 'high', 'high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- VN
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'VN'), (select id from public.religions where code = 'non_religious'), 70,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'VN'), (select id from public.religions where code = 'buddhism'), 14,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'VN'), (select id from public.religions where code = 'christianity'), 8,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'VN'), (select id from public.religions where code = 'traditional'), 5,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'VN'), 300, 10, 'full', 'restricted',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'VN'), 23, 'high', 'high', 'high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- YE
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'YE'), (select id from public.religions where code = 'islam'), 99.9,
  (select id from public.sources where name = 'Pew Research Center'), 2020, now())
on conflict (country_id, religion_id) do update set percentage = excluded.percentage, published_at = now();

insert into public.mission_status (country_id, unreached_people_groups, evangelized_percent, bible_translation_status, missionary_access, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'YE'), 5, 0.02, 'none', 'closed',
  (select id from public.sources where name = 'Joshua Project'), 2024, now())
on conflict (country_id) do update set unreached_people_groups = excluded.unreached_people_groups, evangelized_percent = excluded.evangelized_percent, bible_translation_status = excluded.bible_translation_status, missionary_access = excluded.missionary_access, published_at = now();

insert into public.persecution_status (country_id, wwl_rank, wwl_level, government_restrictions, social_hostilities, source_id, reference_year, published_at)
values ((select id from public.countries where code = 'YE'), 9, 'extreme', 'very_high', 'very_high',
  (select id from public.sources where name = 'World Watch List 2026'), 2026, now())
on conflict (country_id) do update set wwl_rank = excluded.wwl_rank, wwl_level = excluded.wwl_level, government_restrictions = excluded.government_restrictions, social_hostilities = excluded.social_hostilities, published_at = now();

-- 완료