-- 0018_fix_country_currency.sql
-- 0013 수집분이 해외 영토의 통화를 본국에 넣어 둔 두 나라를 바로잡는다.
--   FR: XPF(태평양 프랑) → EUR,  NL: XCG(카리브 길더) → EUR
-- 틀린 값일 때만 고치므로 다시 실행해도 안전하다.

update public.countries
set currency_code = 'EUR',
    updated_at = now()
where (code = 'FR' and currency_code = 'XPF')
   or (code = 'NL' and currency_code = 'XCG');
