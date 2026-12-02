-- public.kya_busitem definition

-- Drop table

-- DROP TABLE kya_busitem;

CREATE TABLE kya_busitem (
	rte_id varchar(20) NULL, -- 노선ID
	bus_nmdb varchar(100) NULL, -- 버스번호
	cty_cd varchar(10) NULL, -- 지역코드
	cty_nm varchar(30) NULL, -- 지역
	n_src varchar(100) NULL, -- 네이버_제공처
	n_bus_tp varchar(30) NULL, -- 네이버_버스유형
	n_firstpos varchar(100) NULL, -- 네이버_출발지
	n_lastpos varchar(100) NULL, -- 네이버_도착지
	n_wd_firstbus varchar(30) NULL, -- 네이버_평일_첫차
	n_wd_lastbus varchar(30) NULL, -- 네이버_평일_막차
	n_sat_firstbus varchar(30) NULL, -- 네이버_토요일_첫차
	n_sat_lastbus varchar(30) NULL, -- 네이버_토요일_막차
	n_sun_firstbus varchar(30) NULL, -- 네이버_일요일_첫차
	n_sun_lastbus varchar(30) NULL, -- 네이버_일요일_막차
	n_hol_firstbus varchar(30) NULL, -- 네이버_휴일_첫차
	n_hol_lastbus varchar(30) NULL, -- 네이버_휴일_막차
	n_wd_itvm varchar(30) NULL, -- 네이버_평일_배차간격
	n_sat_itvm varchar(30) NULL, -- 네이버_토요일_배차간격
	n_sun_itvm varchar(30) NULL, -- 네이버_일요일_배차간격
	n_hol_itvm varchar(30) NULL, -- 네이버_휴일_배차간격
	n_wd_itvc varchar(30) NULL, -- 네이버_평일_배차횟수
	n_sat_itvc varchar(30) NULL, -- 네이버_토요일_배차횟수
	n_sun_itvc varchar(30) NULL, -- 네이버_일요일_배차횟수
	n_hol_itvc varchar(30) NULL, -- 네이버_휴일_배차횟수
	k_src varchar(30) NULL, -- 카카오_제공처
	k_bus_tp varchar(30) NULL, -- 카카오_버스유형
	k_firstpos varchar(100) NULL, -- 카카오_출발지
	k_lastpos varchar(100) NULL, -- 카카오_도착지
	k_wd_firstbus varchar(30) NULL, -- 카카오_평일_첫차
	k_wd_lastbus varchar(30) NULL, -- 카카오_평일_막차
	k_sat_firstbus varchar(30) NULL, -- 카카오_토요일_첫차
	k_sat_lastbus varchar(30) NULL, -- 카카오_토요일_막차
	k_sun_firstbus varchar(30) NULL, -- 카카오_일요일_첫차
	k_sun_lastbus varchar(30) NULL, -- 카카오_일요일_막차
	k_hol_firstbus varchar(30) NULL, -- 카카오_휴일_첫차
	k_hol_lastbus varchar(30) NULL, -- 카카오_휴일_막차
	k_wd_itvm varchar(30) NULL, -- 카카오_평일_배차간격
	k_sat_itvm varchar(30) NULL, -- 카카오_토요일_배차간격
	k_sun_itvm varchar(30) NULL, -- 카카오_일요일_배차간격
	k_hol_itvm varchar(30) NULL, -- 카카오_휴일_배차간격
	k_wd_itvc varchar(30) NULL, -- 카카오_평일_배차횟수
	k_sat_itvc varchar(30) NULL, -- 카카오_토요일_배차횟수
	k_sun_itvc varchar(30) NULL, -- 카카오_일요일_배차횟수
	k_hol_itvc varchar(30) NULL, -- 카카오_휴일_배차횟수
	t_src varchar(30) NULL, -- TAGO_제공처
	t_bus_tp varchar(30) NULL, -- TAGO_버스유형
	t_firstpos varchar(100) NULL, -- TAGO_출발지
	t_lastpos varchar(100) NULL, -- TAGO_도착지
	t_wd_firstbus varchar(30) NULL, -- TAGO_평일_첫차
	t_wd_lastbus varchar(30) NULL, -- TAGO_평일_막차
	t_sat_firstbus varchar(30) NULL, -- TAGO_토요일_첫차
	t_sat_lastbus varchar(30) NULL, -- TAGO_토요일_막차
	t_sun_firstbus varchar(30) NULL, -- TAGO_일요일_첫차
	t_sun_lastbus varchar(30) NULL, -- TAGO_일요일_막차
	t_hol_firstbus varchar(30) NULL, -- TAGO_휴일_첫차
	t_hol_lastbus varchar(30) NULL, -- TAGO_휴일_막차
	t_wd_itvm varchar(30) NULL, -- TAGO_평일_배차간격
	t_sat_itvm varchar(30) NULL, -- TAGO_토요일_배차간격
	t_sun_itvm varchar(30) NULL, -- TAGO_일요일_배차간격
	t_hol_itvm varchar(30) NULL, -- TAGO_휴일_배차간격
	t_wd_itvc varchar(30) NULL, -- TAGO_평일_배차횟수
	t_sat_itvc varchar(30) NULL, -- TAGO_토요일_배차횟수
	t_sun_itvc varchar(30) NULL, -- TAGO_일요일_배차횟수
	t_hol_itvc varchar(30) NULL, -- TAGO_휴일_배차횟수
	src_info varchar(100) NULL, -- 정보제공처
	t_time_src varchar(200) NULL -- TAGO_시간_보완출처
);

-- Column comments

COMMENT ON COLUMN kya_busitem.rte_id IS '노선ID';
COMMENT ON COLUMN kya_busitem.bus_nmdb IS '버스번호';
COMMENT ON COLUMN kya_busitem.cty_cd IS '지역코드';
COMMENT ON COLUMN kya_busitem.cty_nm IS '지역';
COMMENT ON COLUMN kya_busitem.n_src IS '네이버_제공처';
COMMENT ON COLUMN kya_busitem.n_bus_tp IS '네이버_버스유형';
COMMENT ON COLUMN kya_busitem.n_firstpos IS '네이버_출발지';
COMMENT ON COLUMN kya_busitem.n_lastpos IS '네이버_도착지';
COMMENT ON COLUMN kya_busitem.n_wd_firstbus IS '네이버_평일_첫차';
COMMENT ON COLUMN kya_busitem.n_wd_lastbus IS '네이버_평일_막차';
COMMENT ON COLUMN kya_busitem.n_sat_firstbus IS '네이버_토요일_첫차';
COMMENT ON COLUMN kya_busitem.n_sat_lastbus IS '네이버_토요일_막차';
COMMENT ON COLUMN kya_busitem.n_sun_firstbus IS '네이버_일요일_첫차';
COMMENT ON COLUMN kya_busitem.n_sun_lastbus IS '네이버_일요일_막차';
COMMENT ON COLUMN kya_busitem.n_hol_firstbus IS '네이버_휴일_첫차';
COMMENT ON COLUMN kya_busitem.n_hol_lastbus IS '네이버_휴일_막차';
COMMENT ON COLUMN kya_busitem.n_wd_itvm IS '네이버_평일_배차간격';
COMMENT ON COLUMN kya_busitem.n_sat_itvm IS '네이버_토요일_배차간격';
COMMENT ON COLUMN kya_busitem.n_sun_itvm IS '네이버_일요일_배차간격';
COMMENT ON COLUMN kya_busitem.n_hol_itvm IS '네이버_휴일_배차간격';
COMMENT ON COLUMN kya_busitem.n_wd_itvc IS '네이버_평일_배차횟수';
COMMENT ON COLUMN kya_busitem.n_sat_itvc IS '네이버_토요일_배차횟수';
COMMENT ON COLUMN kya_busitem.n_sun_itvc IS '네이버_일요일_배차횟수';
COMMENT ON COLUMN kya_busitem.n_hol_itvc IS '네이버_휴일_배차횟수';
COMMENT ON COLUMN kya_busitem.k_src IS '카카오_제공처';
COMMENT ON COLUMN kya_busitem.k_bus_tp IS '카카오_버스유형';
COMMENT ON COLUMN kya_busitem.k_firstpos IS '카카오_출발지';
COMMENT ON COLUMN kya_busitem.k_lastpos IS '카카오_도착지';
COMMENT ON COLUMN kya_busitem.k_wd_firstbus IS '카카오_평일_첫차';
COMMENT ON COLUMN kya_busitem.k_wd_lastbus IS '카카오_평일_막차';
COMMENT ON COLUMN kya_busitem.k_sat_firstbus IS '카카오_토요일_첫차';
COMMENT ON COLUMN kya_busitem.k_sat_lastbus IS '카카오_토요일_막차';
COMMENT ON COLUMN kya_busitem.k_sun_firstbus IS '카카오_일요일_첫차';
COMMENT ON COLUMN kya_busitem.k_sun_lastbus IS '카카오_일요일_막차';
COMMENT ON COLUMN kya_busitem.k_hol_firstbus IS '카카오_휴일_첫차';
COMMENT ON COLUMN kya_busitem.k_hol_lastbus IS '카카오_휴일_막차';
COMMENT ON COLUMN kya_busitem.k_wd_itvm IS '카카오_평일_배차간격';
COMMENT ON COLUMN kya_busitem.k_sat_itvm IS '카카오_토요일_배차간격';
COMMENT ON COLUMN kya_busitem.k_sun_itvm IS '카카오_일요일_배차간격';
COMMENT ON COLUMN kya_busitem.k_hol_itvm IS '카카오_휴일_배차간격';
COMMENT ON COLUMN kya_busitem.k_wd_itvc IS '카카오_평일_배차횟수';
COMMENT ON COLUMN kya_busitem.k_sat_itvc IS '카카오_토요일_배차횟수';
COMMENT ON COLUMN kya_busitem.k_sun_itvc IS '카카오_일요일_배차횟수';
COMMENT ON COLUMN kya_busitem.k_hol_itvc IS '카카오_휴일_배차횟수';
COMMENT ON COLUMN kya_busitem.t_src IS 'TAGO_제공처';
COMMENT ON COLUMN kya_busitem.t_bus_tp IS 'TAGO_버스유형';
COMMENT ON COLUMN kya_busitem.t_firstpos IS 'TAGO_출발지';
COMMENT ON COLUMN kya_busitem.t_lastpos IS 'TAGO_도착지';
COMMENT ON COLUMN kya_busitem.t_wd_firstbus IS 'TAGO_평일_첫차';
COMMENT ON COLUMN kya_busitem.t_wd_lastbus IS 'TAGO_평일_막차';
COMMENT ON COLUMN kya_busitem.t_sat_firstbus IS 'TAGO_토요일_첫차';
COMMENT ON COLUMN kya_busitem.t_sat_lastbus IS 'TAGO_토요일_막차';
COMMENT ON COLUMN kya_busitem.t_sun_firstbus IS 'TAGO_일요일_첫차';
COMMENT ON COLUMN kya_busitem.t_sun_lastbus IS 'TAGO_일요일_막차';
COMMENT ON COLUMN kya_busitem.t_hol_firstbus IS 'TAGO_휴일_첫차';
COMMENT ON COLUMN kya_busitem.t_hol_lastbus IS 'TAGO_휴일_막차';
COMMENT ON COLUMN kya_busitem.t_wd_itvm IS 'TAGO_평일_배차간격';
COMMENT ON COLUMN kya_busitem.t_sat_itvm IS 'TAGO_토요일_배차간격';
COMMENT ON COLUMN kya_busitem.t_sun_itvm IS 'TAGO_일요일_배차간격';
COMMENT ON COLUMN kya_busitem.t_hol_itvm IS 'TAGO_휴일_배차간격';
COMMENT ON COLUMN kya_busitem.t_wd_itvc IS 'TAGO_평일_배차횟수';
COMMENT ON COLUMN kya_busitem.t_sat_itvc IS 'TAGO_토요일_배차횟수';
COMMENT ON COLUMN kya_busitem.t_sun_itvc IS 'TAGO_일요일_배차횟수';
COMMENT ON COLUMN kya_busitem.t_hol_itvc IS 'TAGO_휴일_배차횟수';
COMMENT ON COLUMN kya_busitem.src_info IS '정보제공처';
COMMENT ON COLUMN kya_busitem.t_time_src IS 'TAGO_시간_보완출처';

-- public.kya_busstn definition

-- Drop table

-- DROP TABLE kya_busstn;

CREATE TABLE kya_busstn (
	bus_nmdb varchar(30) NULL, -- 버스번호
	cmp_rslt varchar(30) NULL, -- 비교결과
	city_nm varchar(50) NULL, -- 지역
	k_rte_id varchar(30) NULL, -- 카카오_버스ID
	k_seq varchar(30) NULL, -- 카카오_순번
	k_stn_id varchar(30) NULL, -- 카카오_정류장번호
	k_stn_nm varchar(100) NULL, -- 카카오_정류장명
	n_rte_id varchar(30) NULL, -- 네이버_버스ID
	n_seq varchar(30) NULL, -- 네이버_순번
	n_stn_id varchar(30) NULL, -- 네이버_정류장번호
	n_stn_nm varchar(100) NULL, -- 네이버_정류장명
	t_rte_id varchar(30) NULL, -- TAGO_버스ID
	t_seq varchar(30) NULL, -- TAGO_순번
	t_stn_id varchar(30) NULL, -- TAGO_정류장번호
	t_stn_nm varchar(100) NULL, -- TAGO_정류장명
	k_bus_tp varchar(30) NULL, -- 카카오_버스유형
	n_bus_tp varchar(30) NULL, -- 네이버_버스유형
	t_bus_tp varchar(30) NULL -- TAGO_버스유형
);

-- Column comments

COMMENT ON COLUMN kya_busstn.bus_nmdb IS '버스번호';
COMMENT ON COLUMN kya_busstn.cmp_rslt IS '비교결과';
COMMENT ON COLUMN kya_busstn.city_nm IS '지역';
COMMENT ON COLUMN kya_busstn.k_rte_id IS '카카오_버스ID';
COMMENT ON COLUMN kya_busstn.k_seq IS '카카오_순번';
COMMENT ON COLUMN kya_busstn.k_stn_id IS '카카오_정류장번호';
COMMENT ON COLUMN kya_busstn.k_stn_nm IS '카카오_정류장명';
COMMENT ON COLUMN kya_busstn.n_rte_id IS '네이버_버스ID';
COMMENT ON COLUMN kya_busstn.n_seq IS '네이버_순번';
COMMENT ON COLUMN kya_busstn.n_stn_id IS '네이버_정류장번호';
COMMENT ON COLUMN kya_busstn.n_stn_nm IS '네이버_정류장명';
COMMENT ON COLUMN kya_busstn.t_rte_id IS 'TAGO_버스ID';
COMMENT ON COLUMN kya_busstn.t_seq IS 'TAGO_순번';
COMMENT ON COLUMN kya_busstn.t_stn_id IS 'TAGO_정류장번호';
COMMENT ON COLUMN kya_busstn.t_stn_nm IS 'TAGO_정류장명';
COMMENT ON COLUMN kya_busstn.k_bus_tp IS '카카오_버스유형';
COMMENT ON COLUMN kya_busstn.n_bus_tp IS '네이버_버스유형';
COMMENT ON COLUMN kya_busstn.t_bus_tp IS 'TAGO_버스유형';


----------------

-- 정류장 부가정보 데이터 비교

with tags as (
    select '(' || substring(n_stn_nm from '\(([^)]+)\)') || ')' as tag, 'naver' as provider
    from kya_busstn
    where n_stn_nm ~ '\([^)]+\)' union all
    select '(' || substring(k_stn_nm from '\(([^)]+)\)') || ')' as tag, 'kakao' as provider
    from kya_busstn
    where k_stn_nm ~ '\([^)]+\)' union all
	select '(' || substring(t_stn_nm from '\(([^)]+)\)') || ')' as tag, 'tago' as provider
    from kya_busstn where t_stn_nm ~ '\([^)]+\)')
select
    tag,
    count(*) filter (where provider = 'naver') as naver,
    count(*) filter (where provider = 'kakao') as kakao,
    count(*) filter (where provider = 'tago')  as tago
from tags group by tag order by tago desc;


-- 정류장 건수 

select
    count(t_stn_id) as tago,
    count(n_stn_id) as naver,
    count(k_stn_id) as kakao,
    count(*) as total
from kya_busstn;


-- TAGO와 타사 정류장 번호 비교

with classified as (
    select 'TAGO' AS provider,
        case
            when t_stn_id is null or t_stn_id = '' then '데이터없음'
            when t_stn_id = '미정차' then '미정차'
            when t_stn_id ~ '^[0-9]+$' then '번호'
            else t_stn_id
        end as stn_type
    from kya_busstn union all
    select '네이버',
        case
            when n_stn_id is null or n_stn_id = '' then '데이터없음'
            when n_stn_id = '미정차' then '미정차'
            when n_stn_id ~ '^[0-9]+$' then '번호'
            else n_stn_id
        end
    from kya_busstn union all
    select '카카오',
        case
            when k_stn_id is null or k_stn_id = '' then '데이터없음'
            when k_stn_id = '미정차' then '미정차'
            when k_stn_id ~ '^[0-9]+$' then '번호'
            else k_stn_id
        end
    from kya_busstn)
select
    provider,
    COALESCE(stn_type, '합계') AS stn_type,
    COUNT(*) AS cnt
from classified
group by grouping sets ((provider, stn_type), (provider))
order by provider, stn_type is null, stn_type;


-- 정류장ID 값이 null인지 빈 문자열인지 확인해주는 쿼리
SELECT
    COUNT(*) FILTER (WHERE t_stn_id IS NULL) AS tago_null,
    COUNT(*) FILTER (WHERE t_stn_id = '') AS tago_empty,
    COUNT(*) FILTER (WHERE t_stn_id IS NOT NULL AND t_stn_id <> '') AS tago_real_value,
    COUNT(*) FILTER (WHERE n_stn_id IS NULL) AS naver_null,
    COUNT(*) FILTER (WHERE n_stn_id = '') AS naver_empty,
    COUNT(*) FILTER (WHERE n_stn_id IS NOT NULL AND n_stn_id <> '') AS naver_real_value,
    COUNT(*) FILTER (WHERE k_stn_id IS NULL) AS kakao_null,
    COUNT(*) FILTER (WHERE k_stn_id = '') AS kakao_empty,
    COUNT(*) FILTER (WHERE k_stn_id IS NOT NULL AND k_stn_id <> '') AS kakao_real_value
FROM kya_busstn;


-- TAGO와 타사 정류장명 비교(완전일치)

with compared as (
    select
        case
            when t_stn_nm is not null and t_stn_nm <> ''
             and n_stn_nm is not null and n_stn_nm <> ''
            then case
                when cmp_rslt = 'SOURCE_MISSING' then false
                else (t_stn_nm = n_stn_nm)
            end
        end as n_match,
        case
            when t_stn_nm is not null and t_stn_nm <> ''
             and k_stn_nm is not null and k_stn_nm <> ''
            then case
                when cmp_rslt = 'SOURCE_MISSING' then false
                else (t_stn_nm = k_stn_nm)
            end
        end as k_match from kya_busstn)
select
    'TAGO vs 네이버' as 비교대상,
    round(
        100.0 * count(*) filter (where n_match = true)
        / nullif(count(*) filter (where n_match is not null), 0), 1
    ) || '%' as 일치율,
    count(*) filter (where n_match = false) || '/' ||
        count(*) filter (where n_match is not null) as 불일치
from compared union all
select
    'TAGO vs 카카오' as 비교대상,
    round(
        100.0 * count(*) filter (where k_match = true)
        / NULLIF(count(*) filter (where k_match is not null), 0), 1
    ) || '%' as 일치율,
    count(*) filter (where k_match = false) || '/' ||
        count(*) filter (where k_match is not null) as 불일치
from compared;


-- 완전일치 불일치건 데이터 확인하는 쿼리

SELECT
    bus_nmdb,
    t_stn_nm,
    n_stn_nm,
    k_stn_nm,
    cmp_rslt,
    CASE
        WHEN t_stn_nm IS NOT NULL AND t_stn_nm <> ''
         AND n_stn_nm IS NOT NULL AND n_stn_nm <> ''
         AND (cmp_rslt = 'SOURCE_MISSING' OR t_stn_nm <> n_stn_nm)
        THEN TRUE ELSE FALSE
    END AS n_mismatch,
    CASE
        WHEN t_stn_nm IS NOT NULL AND t_stn_nm <> ''
         AND k_stn_nm IS NOT NULL AND k_stn_nm <> ''
         AND (cmp_rslt = 'SOURCE_MISSING' OR t_stn_nm <> k_stn_nm)
        THEN TRUE ELSE FALSE
    END AS k_mismatch
FROM kya_busstn
WHERE
    -- 네이버 비교대상인데 불일치이거나, 카카오 비교대상인데 불일치인 행만
    (t_stn_nm IS NOT NULL AND t_stn_nm <> ''
     AND n_stn_nm IS NOT NULL AND n_stn_nm <> ''
     AND (cmp_rslt = 'SOURCE_MISSING' OR t_stn_nm <> n_stn_nm))
    OR
    (t_stn_nm IS NOT NULL AND t_stn_nm <> ''
     AND k_stn_nm IS NOT NULL AND k_stn_nm <> ''
     AND (cmp_rslt = 'SOURCE_MISSING' OR t_stn_nm <> k_stn_nm))
ORDER BY bus_nmdb, city_nm;


-- TAGO와 타사 정류장명 비교(부분일치)

with compared as (
    select
        case when t_stn_nm is not null and t_stn_nm <> ''
             and n_stn_nm is not null and n_stn_nm <> ''
             then case
                when cmp_rslt = 'SOURCE_MISSING' then false
                else (
                    regexp_replace(t_stn_nm, '\(.*?\)', '', 'g')
                    = regexp_replace(n_stn_nm, '\(.*?\)', '', 'g')) end
        end as n_match,
        case when t_stn_nm is not null and t_stn_nm <> ''
             and k_stn_nm is not null and k_stn_nm <> ''
             then case
                when cmp_rslt = 'SOURCE_MISSING' then false
                else (
                    regexp_replace(t_stn_nm, '\(.*?\)', '', 'g')
                    = regexp_replace(k_stn_nm, '\(.*?\)', '', 'g')) end
        end as k_match
    from kya_busstn)
select
    'TAGO vs 네이버' as 비교대상,
    round(
        100.0 * count(*) filter (where n_match = true)
        / nullif(count(*) filter (where n_match is not null), 0), 1
    ) || '%' as 일치율,
    count(*) filter (where n_match = false) || '/' ||
        count(*) filter (where n_match is not null) as 불일치
from compared union all
select
    'TAGO vs 카카오' as 비교대상,
    ROUND(
        100.0 * COUNT(*) filter (where k_match = true)
        / NULLIF(COUNT(*) filter (where k_match is not null), 0), 1
    ) || '%' as 일치율,
    COUNT(*) filter (where k_match = false) || '/' ||
        COUNT(*) filter (where k_match is not null) as 불일치
from compared;


-- 정류장 번호 일치율

with classified as (
    select
        cmp_rslt,
        t_stn_id,
        n_stn_id,
        k_stn_id,
        (t_stn_id ~ '^[0-9]+$') as t_is_num,
        (n_stn_id ~ '^[0-9]+$') as n_is_num,
        (k_stn_id ~ '^[0-9]+$') as k_is_num from kya_busstn),
compared as (
    select
        case when t_is_num and n_is_num then
        	case when cmp_rslt = 'SOURCE_MISSING' then false
            	else (t_stn_id = n_stn_id)
        	end
        end as n_match,
        case when t_is_num and k_is_num then
        	case when cmp_rslt = 'SOURCE_MISSING' then false
            	else (t_stn_id = k_stn_id)
            end
        end as k_match from classified)
select
    'TAGO vs 네이버' as 비교대상,
    round(
        100.0 * count(*) filter (where n_match = true)
        / nullif(count(*) filter (where n_match is not null), 0), 1
    ) || '%' as 일치율,
    count(*) filter (where n_match = false) || '/' ||
        count(*) filter (where n_match is not null) as 불일치
from compared union all
select
    'TAGO vs 카카오' as 비교대상,
    round(
        100.0 * count(*) filter (where k_match = true)
        / nullif(count(*) filter (where k_match is not null), 0), 1
    ) || '%' as 일치율,
    count(*) filter (where k_match = false) || '/' ||
        count(*) filter (where k_match is not null) as 불일치
from compared;

-- 검증용 쿼리

SELECT
    bus_nmdb,
    city_nm,
    t_stn_id,
    n_stn_id,
    k_stn_id,
    cmp_rslt,
    CASE
        WHEN t_stn_id ~ '^[0-9]+$' AND n_stn_id ~ '^[0-9]+$'
         AND (cmp_rslt = 'SOURCE_MISSING' OR t_stn_id <> n_stn_id)
        THEN TRUE ELSE FALSE
    END AS n_mismatch,
    CASE
        WHEN t_stn_id ~ '^[0-9]+$' AND k_stn_id ~ '^[0-9]+$'
         AND (cmp_rslt = 'SOURCE_MISSING' OR t_stn_id <> k_stn_id)
        THEN TRUE ELSE false
    END AS k_mismatch
FROM kya_busstn
WHERE
    (t_stn_id ~ '^[0-9]+$' AND n_stn_id ~ '^[0-9]+$'
     AND (cmp_rslt = 'SOURCE_MISSING' OR t_stn_id <> n_stn_id))
    OR
    (t_stn_id ~ '^[0-9]+$' AND k_stn_id ~ '^[0-9]+$'
     AND (cmp_rslt = 'SOURCE_MISSING' OR t_stn_id <> k_stn_id))
ORDER BY bus_nmdb, city_nm;

-- 첫차, 막차 카운트 쿼리

select '평일 첫차' as 구분,
    count(*) filter(where t_wd_firstbus is not null and t_wd_firstbus <> '') as tago,
    count(*) filter(where n_wd_firstbus is not null and n_wd_firstbus <> '') as naver,
    count(*) filter(where k_wd_firstbus is not null and k_wd_firstbus <> '') as kakao
from kya_busitem union all
select '평일 막차',
    count(*) filter(where t_wd_lastbus is not null and t_wd_lastbus <> ''),
    count(*) filter(where n_wd_lastbus is not null and n_wd_lastbus <> ''),
    count(*) filter(where k_wd_lastbus is not null and k_wd_lastbus <> '')
from kya_busitem union all
select '토요일 첫차',
    count(*) filter(where t_sat_firstbus is not null and t_sat_firstbus <> ''),
    count(*) filter(where n_sat_firstbus is not null and n_sat_firstbus <> ''),
    count(*) filter(where k_sat_firstbus is not null and k_sat_firstbus <> '')
from kya_busitem union all
select '토요일 막차',
    count(*) filter(where t_sat_lastbus is not null and t_sat_lastbus <> ''),
    count(*) filter(where n_sat_lastbus is not null and n_sat_lastbus <> ''),
    count(*) filter(where k_sat_lastbus is not null and k_sat_lastbus <> '')
from kya_busitem union all
select '일요일 첫차',
    count(*) filter(where t_sun_firstbus is not null and t_sun_firstbus <> ''),
    count(*) filter(where n_sun_firstbus is not null and n_sun_firstbus <> ''),
    count(*) filter(where k_sun_firstbus is not null and k_sun_firstbus <> '')
from kya_busitem union all
select '일요일 막차',
    count(*) filter(where t_sun_lastbus is not null and t_sun_lastbus <> ''),
    count(*) filter(where n_sun_lastbus is not null and n_sun_lastbus <> ''),
    count(*) filter(where k_sun_lastbus is not null and k_sun_lastbus <> '')
from kya_busitem union all
select '휴일 첫차',
    count(*) filter(where t_hol_firstbus is not null and t_hol_firstbus <> ''),
    count(*) filter(where n_hol_firstbus is not null and n_hol_firstbus <> ''),
    count(*) filter(where k_hol_firstbus is not null and k_hol_firstbus <> '')
from kya_busitem union all
select '휴일 막차',
    count(*) filter(where t_hol_lastbus is not null and t_hol_lastbus <> ''),
    count(*) filter(where n_hol_lastbus is not null and n_hol_lastbus <> ''),
    count(*) filter(where k_hol_lastbus is not null and k_hol_lastbus <> '')
from kya_busitem;


-- 2106 + 969 = 3075(평일 첫차 기준)

select count(*) from kya_busitem;

-- 첫차, 막차 없는 데이터(검증용)

SELECT '평일 첫차' AS 구분,
    COUNT(*) FILTER (WHERE t_wd_firstbus IS NULL OR t_wd_firstbus = '') AS tago,
    COUNT(*) FILTER (WHERE n_wd_firstbus IS NULL OR n_wd_firstbus = '') AS naver,
    COUNT(*) FILTER (WHERE k_wd_firstbus IS NULL OR k_wd_firstbus = '') AS kakao
FROM kya_busitem UNION ALL
SELECT '평일 막차',
    COUNT(*) FILTER (WHERE t_wd_lastbus IS NULL OR t_wd_lastbus = ''),
    COUNT(*) FILTER (WHERE n_wd_lastbus IS NULL OR n_wd_lastbus = ''),
    COUNT(*) FILTER (WHERE k_wd_lastbus IS NULL OR k_wd_lastbus = '')
FROM kya_busitem UNION ALL
SELECT '토요일 첫차',
    COUNT(*) FILTER (WHERE t_sat_firstbus IS NULL OR t_sat_firstbus = ''),
    COUNT(*) FILTER (WHERE n_sat_firstbus IS NULL OR n_sat_firstbus = ''),
    COUNT(*) FILTER (WHERE k_sat_firstbus IS NULL OR k_sat_firstbus = '')
FROM kya_busitem UNION ALL
SELECT '토요일 막차',
    COUNT(*) FILTER (WHERE t_sat_lastbus IS NULL OR t_sat_lastbus = ''),
    COUNT(*) FILTER (WHERE n_sat_lastbus IS NULL OR n_sat_lastbus = ''),
    COUNT(*) FILTER (WHERE k_sat_lastbus IS NULL OR k_sat_lastbus = '')
FROM kya_busitem UNION ALL
SELECT '일요일 첫차',
    COUNT(*) FILTER (WHERE t_sun_firstbus IS NULL OR t_sun_firstbus = ''),
    COUNT(*) FILTER (WHERE n_sun_firstbus IS NULL OR n_sun_firstbus = ''),
    COUNT(*) FILTER (WHERE k_sun_firstbus IS NULL OR k_sun_firstbus = '')
FROM kya_busitem UNION ALL
SELECT '일요일 막차',
    COUNT(*) FILTER (WHERE t_sun_lastbus IS NULL OR t_sun_lastbus = ''),
    COUNT(*) FILTER (WHERE n_sun_lastbus IS NULL OR n_sun_lastbus = ''),
    COUNT(*) FILTER (WHERE k_sun_lastbus IS NULL OR k_sun_lastbus = '')
FROM kya_busitem UNION ALL
SELECT '휴일 첫차',
    COUNT(*) FILTER (WHERE t_hol_firstbus IS NULL OR t_hol_firstbus = ''),
    COUNT(*) FILTER (WHERE n_hol_firstbus IS NULL OR n_hol_firstbus = ''),
    COUNT(*) FILTER (WHERE k_hol_firstbus IS NULL OR k_hol_firstbus = '')
FROM kya_busitem UNION ALL
SELECT '휴일 막차',
    COUNT(*) FILTER (WHERE t_hol_lastbus IS NULL OR t_hol_lastbus = ''),
    COUNT(*) FILTER (WHERE n_hol_lastbus IS NULL OR n_hol_lastbus = ''),
    COUNT(*) FILTER (WHERE k_hol_lastbus IS NULL OR k_hol_lastbus = '')
FROM kya_busitem;
