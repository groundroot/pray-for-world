-- 0007_sources_public_view.sql
-- SECURITY.md §6: 박해 지수·종교 비율은 출처 공개 필수.
-- sources 테이블은 write 전용(deny)으로 유지하되, 공개 뷰(public_sources)로
-- 출처명·조직·URL·기준 연도만 anon에 노출한다.
-- (verified_at, license 등 운영 메타데이터는 뷰에서 제외)

create or replace view public.public_sources as
select id, name, organization, url, reference_year
from public.sources;

alter view public.public_sources owner to postgres;

revoke all on public.public_sources from anon, authenticated;
grant select on public.public_sources to anon, authenticated;

-- 지표 테이블에서 public_sources로 조인 가능하도록 FK 관계 유지 (source_id 참조)
-- PostgREST가 뷰를 FK로 인식하지 못하므로, 지표 조회는 source_id로 2단계 조회 사용
