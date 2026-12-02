-- nk_gg_businfo의 최종 수정 버전 (파일: nk_stn_ky)

create table nk_stn_ky (

	cpn varchar(100) NULL,

	rte_id varchar(100) NULL,

	seq varchar(10) NULL,

	ars_id varchar(100) NULL,

	station_nm varchar(100) NULL,

	worker varchar(50) NULL,

	cty_cd varchar(10) NULL

);



-- 경기도에서 제공하는 정류장 데이터 (파일: nk_kybus_202607081712)

CREATE TABLE nk_kybus (

	seq varchar(10) NULL,

	station_nm varchar(100) NULL,

	gps_x varchar(20) NULL,

	gps_y varchar(20) NULL,

	map_x varchar(20) NULL,

	map_y varchar(20) NULL,

	x varchar(20) NULL,

	y varchar(20) NULL,

	station_id varchar(20) NULL,

	mobile_no varchar(20) NULL

);


-- seq를 기준으로 n, k 데이터를 비교하는 쿼리

select  n.seq as n_seq,
		n.ars_id as n_ars_id,
		n.station_nm as n_station_nm,
		k.seq as k_seq,
		k.ars_id as k_ars_id,
		k.station_nm as k_station_nm
from (select * from nk_stn_ky where rte_id = 'GGB234001243' and cpn = 'N') n
full outer join
	(select * from nk_stn_ky where rte_id = 'GGB234001243' and cpn = 'K') k
on n.seq = k.seq
order by coalesce(n.seq, k.seq)::int;

select * from nk_stn_ky;

/* 요구 사항: 가끔씩 정류장 순서, 이름이 어긋난 노선이 있는데
 * 조인을 통해서 어긋난 순서를 맞추는 작업
 * */

with n as (
	select *, row_number() over (
				partition by station_nm
				order by seq::int) as occurrence
	from nk_stn_ky where rte_id = 'GGB228000010' and cpn = 'N'),
k as (
	select *, row_number() over (
				partition by station_nm
				order by seq::int) as occurrence
	from nk_stn_ky where rte_id = 'GGB228000010' and cpn = 'K')
select n.seq as n_seq,
		n.station_nm as naver,
		n.occurrence as n_occ,
		k.seq as k_seq,
		k.station_nm as kakao,
		k.occurrence as k_occ
from n full outer join k on n.station_nm = k.station_nm
		and n.occurrence = k.occurrence
order by coalesce(n.seq, k.seq)::int;



-- 조인 가능 노선, 조인 불가능 노선 카운트 하는 쿼리
with n as (
    select
        rte_id,
        seq,
        trim(case when ars_id = '미정차' then '' else ars_id end) as ars_id,
        trim(regexp_replace(station_nm, '\(.*?\)$', '')) as station_nm
    from nk_stn_ky
    where cpn = 'N'
),
k as (
    select
        rte_id,
        seq,
        trim(case when ars_id = '미정차' then '' else ars_id end) as ars_id,
        trim(regexp_replace(station_nm, '\(.*?\)$', '')) as station_nm
    from nk_stn_ky
    where cpn = 'K'
),
route_stats as (
    select
        coalesce(n.rte_id, k.rte_id) as rte_id,
        count(*) filter (
            where n.seq is null
               or k.seq is null
               or n.station_nm <> k.station_nm
               or n.ars_id is distinct from k.ars_id
        ) as mismatched_cnt
    from n
    full outer join k
        on n.rte_id = k.rte_id
        and n.seq = k.seq
    group by coalesce(n.rte_id, k.rte_id)
)
select
    count(*) filter (where mismatched_cnt = 0) as "조인 가능 노선",
    count(*) filter (where mismatched_cnt > 0) as "조인 불가능 노선",
    count(*) as totalCount
from route_stats;


-- 조인 불가능한 노선 823개의 노선을 어떤 조건으로 조인할 수 있을지에 대한 쿼리
-- 각 노선 별 n_only, k_only, ars_different 조건 중 어느 조건에 위배되는지 카운트하는 쿼리
with n as (
    select
        rte_id,
        seq,
        nullif(trim(case when ars_id = '미정차' then '' else ars_id end), '') as ars_id,
        trim(regexp_replace(regexp_replace(station_nm, '\(.*?\)', '', 'g'), '\s+', ' ', 'g')) as station_nm
    from nk_stn_ky
    where cpn = 'N'
),
k as (
    select
        rte_id,
        seq,
        nullif(trim(case when ars_id = '미정차' then '' else ars_id end), '') as ars_id,
        trim(regexp_replace(regexp_replace(station_nm, '\(.*?\)', '', 'g'), '\s+', ' ', 'g')) as station_nm
    from nk_stn_ky
    where cpn = 'K'
),
-- 조인 키: rte_id + station_nm(괄호제거) + 동일명 등장 순번(occurrence)
n_occ as (
    select
        n.*,
        row_number() over (partition by n.rte_id, n.station_nm order by n.seq::int) as occurrence
    from n
),
k_occ as (
    select
        k.*,
        row_number() over (partition by k.rte_id, k.station_nm order by k.seq::int) as occurrence
    from k
),
joined as (
    select
        coalesce(n_occ.rte_id, k_occ.rte_id) as rte_id,
        n_occ.seq as n_seq,
        k_occ.seq as k_seq,
        n_occ.station_nm as n_station_nm,
        k_occ.station_nm as k_station_nm,
        n_occ.ars_id as n_ars_id,
        k_occ.ars_id as k_ars_id,
        case
            when n_occ.rte_id is null then 'K_ONLY'          -- 이 이름의 정류장이 K에만 있음
            when k_occ.rte_id is null then 'N_ONLY'          -- 이 이름의 정류장이 N에만 있음
            when n_occ.ars_id is distinct from k_occ.ars_id then 'ARS_ID_DIFF'
            else 'MATCHED'
        end as match_status
    from n_occ
    full outer join k_occ
        on n_occ.rte_id = k_occ.rte_id
        and n_occ.station_nm = k_occ.station_nm
        and n_occ.occurrence = k_occ.occurrence
),
route_stats as (
    select
        rte_id,
        count(*) filter (where match_status <> 'MATCHED') as mismatched_cnt,
        count(*) as total_cnt
    from joined
    group by rte_id
)
select
    rte_id,
    count(*) filter (where match_status = 'N_ONLY') as n_only_cnt,
    count(*) filter (where match_status = 'K_ONLY') as k_only_cnt,
    count(*) filter (where match_status = 'ARS_ID_DIFF') as ars_diff_cnt,
    count(*) filter (where match_status = 'MATCHED') as matched_cnt,
    count(*) as total_cnt
from joined
group by rte_id
having count(*) filter (where match_status <> 'MATCHED') > 0
order by total_cnt desc;


-- 개별 노선별 조인 가능 상태 확인하는 쿼리
with n as (
    select
        *,
        trim(regexp_replace(regexp_replace(station_nm, '\(.*?\)', '', 'g'), '\s+', ' ', 'g')) as station_nm_norm,
        nullif(trim(case when ars_id = '미정차' then '' else ars_id end), '') as ars_id_norm,
        row_number() over (
            partition by trim(regexp_replace(regexp_replace(station_nm, '\(.*?\)', '', 'g'), '\s+', ' ', 'g'))
            order by seq::int
        ) as occurrence
    from nk_stn_ky
    where rte_id = 'GGB233000457' and cpn = 'N'
),
k as (
    select
        *,
        trim(regexp_replace(regexp_replace(station_nm, '\(.*?\)', '', 'g'), '\s+', ' ', 'g')) as station_nm_norm,
        nullif(trim(case when ars_id = '미정차' then '' else ars_id end), '') as ars_id_norm,
        row_number() over (
            partition by trim(regexp_replace(regexp_replace(station_nm, '\(.*?\)', '', 'g'), '\s+', ' ', 'g'))
            order by seq::int
        ) as occurrence
    from nk_stn_ky
    where rte_id = 'GGB233000457' and cpn = 'K'
)
select
    n.seq as n_seq,
    n.station_nm as naver,
    n.station_nm_norm as naver_norm,
    n.ars_id as n_ars_id_raw,
    n.ars_id_norm as n_ars_id,
    n.occurrence as n_occ,
    k.seq as k_seq,
    k.station_nm as kakao,
    k.station_nm_norm as kakao_norm,
    k.ars_id as k_ars_id_raw,
    k.ars_id_norm as k_ars_id,
    k.occurrence as k_occ,
    case
        when n.station_nm_norm is null then 'K_ONLY'
        when k.station_nm_norm is null then 'N_ONLY'
        when n.ars_id_norm is distinct from k.ars_id_norm then 'ARS_ID_DIFF'
        else 'MATCHED'
    end as match_status
from n
full outer join k
    on n.station_nm_norm = k.station_nm_norm
    and n.occurrence = k.occurrence
order by coalesce(n.seq, k.seq)::int;


-- GROUP BY: 행 개수가 줄어듦 (요약됨)
select station_nm, count(*) 
from nk_stn_ky
where rte_id = '241312019' and cpn = 'N'
group by station_nm;


-- 윈도우 함수: 행 개수가 그대로임 (원본 유지)
select seq, station_nm,
       row_number() over (partition by station_nm order by seq) as occurrence
from nk_stn_ky
where rte_id = '241312019' and cpn = 'N';


-- 확인사항 - 동일한 정류장순번이지만 정류장번호가 다른 경우 

select coalesce(k.cpn,n.cpn) cpn

,coalesce(k.seq,n.seq) seq

,coalesce(k.rte_id,n.rte_id)

,k.ars_id

,k.station_nm k_stn_nm

,n.ars_id 

,n.station_nm n_stn_nm

,coalesce(k.worker,n.worker) worker

from (

select *

from nk_stn_ky 

where cpn = 'K'

) K full outer join (

select *

from nk_stn_ky 

where cpn = 'N'

) N

on (k.rte_id  = n.rte_id and k.seq = n.seq)

where coalesce(k.ars_id,'y') != coalesce(n.ars_id,'x') --or (n.rte_id is null or k.rte_id is null)

--and coalesce(k.rte_id,n.rte_id) = '241204007'

--and coalesce(k.worker, n.worker) like '%%'

order by coalesce(k.rte_id,n.rte_id), coalesce(k.seq::int,n.seq::int);





/* 현재 경기도에서 제공하는 데이터와 N/K 버스 정류장 정보 간에 불일치 목록 

	-> 노선 구간 변경 등과 같은 사유로 발생한 것으로 판단되므로 해당 노선 전체에 대한 재검토
	
	지도 들어가서 정류장 	번호 일치하는지 체크 */

 select *

 from (

  select b.*

 from nk_kybus a right outer join ( select * from nk_stn_ky b where ars_id != '' and ars_id !='미정차') b

 on ( a.mobile_no = b.ars_id)

 where a.mobile_no is null and worker = '김상빈') 
 
 order by cpn, rte_id, seq::int;