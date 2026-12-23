-- 0021_delete_own_account.sql
-- 로그인한 사용자가 자기 계정을 지운다 (App Store 5.1.1(v), Google Play 계정 삭제 요건).
-- service role은 일반 사용자 경로에 쓰지 않으므로(SECURITY.md §5) auth.uid()만 지우는 함수를 둔다.
-- profiles·prayer_sessions는 auth.users의 on delete cascade로 함께 지워진다.
-- prayer_events에는 사용자와 연결할 정보가 없어 익명 집계로 남는다.

create or replace function public.delete_own_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := auth.uid();
begin
  if uid is null then
    raise exception 'not authenticated';
  end if;
  -- 에디터가 쓴 기도제목은 남기고 작성자만 비운다 (created_by에는 삭제 규칙이 없다)
  update public.prayer_topics set created_by = null where created_by = uid;
  delete from auth.users where id = uid;
end;
$$;

revoke execute on function public.delete_own_account() from public, anon;
grant execute on function public.delete_own_account() to authenticated;
