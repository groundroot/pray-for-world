-- 0011_christian_countries_religion_seed.sql
-- 기독교 국가 종교 데이터 시드 — 기도 wire(기독교 → 비기독교) 출발 국가 필요
-- 출처: Pew Research Center 2020 (SECURITY.md §6 — 출처·기준 연도 명시)
-- 기존 18개국은 대부분 비기독교 국가라, 기독교 비율 ≥50% 국가를 추가한다.

-- 출처 등록 (이미 있으면 무시)
insert into public.sources (name, organization, url, reference_year, verified_at)
values ('Pew Research Center', 'Pew Research', 'https://www.pewresearch.org', 2020, now())
on conflict (name) do nothing;

-- 기독교 국가 종교 구성 시드 (percentage: 기독교 비율 ≥50%)
-- (country_id, religion_id, percentage, source_id, reference_year, published_at)
insert into public.country_religions (country_id, religion_id, percentage, source_id, reference_year, published_at)
values
  -- 한국 (KR): 기독교 약 27.6% (개신교+천주교) — 나머지는 무종교·불교
  ((select id from public.countries where code = 'KR'), (select id from public.religions where code = 'christianity'), 27.6, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'KR'), (select id from public.religions where code = 'buddhism'), 15.5, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'KR'), (select id from public.religions where code = 'non_religious'), 46.6, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 미국 (US): 기독교 약 70.6% (개신교+천주교 등)
  ((select id from public.countries where code = 'US'), (select id from public.religions where code = 'christianity'), 70.6, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'US'), (select id from public.religions where code = 'non_religious'), 22.8, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 브라질 (BR): 기독교 약 88.8%
  ((select id from public.countries where code = 'BR'), (select id from public.religions where code = 'christianity'), 88.8, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'BR'), (select id from public.religions where code = 'non_religious'), 8.4, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 필리핀 (PH): 기독교 약 92.5%
  ((select id from public.countries where code = 'PH'), (select id from public.religions where code = 'christianity'), 92.5, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'PH'), (select id from public.religions where code = 'islam'), 5.5, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 멕시코 (MX): 기독교 약 95%
  ((select id from public.countries where code = 'MX'), (select id from public.religions where code = 'christianity'), 95.0, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 독일 (DE): 기독교 약 57%
  ((select id from public.countries where code = 'DE'), (select id from public.religions where code = 'christianity'), 57.0, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'DE'), (select id from public.religions where code = 'non_religious'), 36.0, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'DE'), (select id from public.religions where code = 'islam'), 5.0, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 영국 (GB): 기독교 약 59.5%
  ((select id from public.countries where code = 'GB'), (select id from public.religions where code = 'christianity'), 59.5, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'GB'), (select id from public.religions where code = 'non_religious'), 31.2, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 캐나다 (CA): 기독교 약 67.3%
  ((select id from public.countries where code = 'CA'), (select id from public.religions where code = 'christianity'), 67.3, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'CA'), (select id from public.religions where code = 'non_religious'), 23.9, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 오스트레일리아 (AU): 기독교 약 52.1%
  ((select id from public.countries where code = 'AU'), (select id from public.religions where code = 'christianity'), 52.1, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'AU'), (select id from public.religions where code = 'non_religious'), 30.1, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 남아프리카공화국 (ZA): 기독교 약 79.8%
  ((select id from public.countries where code = 'ZA'), (select id from public.religions where code = 'christianity'), 79.8, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 케냐 (KE): 기독교 약 84.8%
  ((select id from public.countries where code = 'KE'), (select id from public.religions where code = 'christianity'), 84.8, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 우간다 (UG): 기독교 약 86.7%
  ((select id from public.countries where code = 'UG'), (select id from public.religions where code = 'christianity'), 86.7, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 가나 (GH): 기독교 약 74.9%
  ((select id from public.countries where code = 'GH'), (select id from public.religions where code = 'christianity'), 74.9, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),

  -- 에티오피아 (ET): 기독교 약 62.8%
  ((select id from public.countries where code = 'ET'), (select id from public.religions where code = 'christianity'), 62.8, (select id from public.sources where name = 'Pew Research Center'), 2020, now()),
  ((select id from public.countries where code = 'ET'), (select id from public.religions where code = 'islam'), 34.6, (select id from public.sources where name = 'Pew Research Center'), 2020, now())

on conflict (country_id, religion_id) do update set
  percentage = excluded.percentage,
  source_id = excluded.source_id,
  reference_year = excluded.reference_year,
  published_at = now();
