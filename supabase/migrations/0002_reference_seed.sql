-- 0002_reference_seed.sql
-- 종교·언어 참조 데이터 시드 (MVP 0.1)

insert into public.religions (code, sort_order) values
  ('christianity',   1),
  ('islam',          2),
  ('hinduism',       3),
  ('buddhism',       4),
  ('traditional',    5),
  ('non_religious',  6),
  ('other',          7)
on conflict (code) do nothing;

insert into public.languages (code, native_name) values
  ('en', 'English'),
  ('ko', '한국어'),
  ('zh', '中文'),
  ('ja', '日本語'),
  ('es', 'Español'),
  ('ar', 'العربية'),
  ('hi', 'हिन्दी'),
  ('bn', 'বাংলা'),
  ('pt', 'Português'),
  ('ru', 'Русский'),
  ('fr', 'Français'),
  ('id', 'Bahasa Indonesia'),
  ('th', 'ไทย'),
  ('vi', 'Tiếng Việt'),
  ('ur', 'اردو'),
  ('fa', 'فارسی'),
  ('my', 'မြန်မာဘာသာ'),
  ('km', 'ភាសាខ្មែរ'),
  ('lo', 'ພາສາລາວ'),
  ('ne', 'नेपाली')
on conflict (code) do nothing;
