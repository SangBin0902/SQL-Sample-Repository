/* ============================================================
 * 추석 연휴 일자별 API 조회 건수 요약
 *
 * :st_ymd = 조회 시작일 (YYYYMMDD)
 * :et_ymd = 조회 종료일 (YYYYMMDD)
 *
 * 분류
 * ------------------------------------------------------------
 * 철도       : 13(열차) + 14(도시철도)
 * PM         : 17
 * 항공       : 11
 * 고속·시외  : 1602(고속버스) + 1601(시외버스)
 *
 * 소계 = 위 네 종류의 합
 * ============================================================ */

with params as (
    select
        to_date(:st_ymd::text, 'YYYYMMDD') as st_dt,
        to_date(:et_ymd::text, 'YYYYMMDD') as et_dt),
/* ------------------------------------------------------------
 * 조회기간 날짜 생성
 *
 * API 호출이 없는 날짜도 0건으로 출력하기 위함
 * ------------------------------------------------------------ */
calendar as (
    select
        generate_series(
            (select st_dt from params),
            (select et_dt from params),
            interval '1 day'
        )::date as dt),
/* ------------------------------------------------------------
 * 교통수단 코드 → API 번호 매핑
 *
 * 기존 쿼리의 tb 부분을 그대로 CTE로 분리
 * ------------------------------------------------------------ */
api_mapping as (
    select
        a.cd_ref,
        a.trnp_mean_cd,
        b.trnp_mean_nm,
        c.api_no
    from (
        select
            trnp_mean_cd,
            case
                /* 고속 / 시외는 4자리 코드 유지 */
                when substr(trnp_mean_cd, 1, 4)
                     in ('1601', '1602')
                then trnp_mean_cd

                /* 나머지는 앞 2자리 기준 */
                when substr(trnp_mean_cd, 1, 2)
                     in ('00','11','12','13','14','15','17','18','19','20','31','32','33','41')
                then substr(trnp_mean_cd, 1, 2)
            end as cd_ref
        from t_dsd_trnp_meanc1
    ) a
    inner join t_dsd_trnp_meanc1 b on a.cd_ref = b.trnp_mean_cd
    inner join t_api_apim1 c on a.trnp_mean_cd = c.trnp_mean_cd
    where a.cd_ref is not null),

/* ------------------------------------------------------------
 * API 요청 원본 집계
 *
 * 날짜 + API 번호 기준
 * ------------------------------------------------------------ */
api_request as (
    select
        a.dmnd_rcpt_dt::date as dt,
        a.pvsn_api_no,
        COUNT(*) as cnt
    from t_dsd_plco_dmnd_apil1 a
    cross join params p
    where a.dmnd_rcpt_dt >= p.st_dt
      and a.dmnd_rcpt_dt < p.et_dt + interval '1 day'
      and a.pvsn_api_no <> ''
    group by a.dmnd_rcpt_dt::date, a.pvsn_api_no),

/* ------------------------------------------------------------
 * API 번호에 교통수단 코드 붙이기
 * ------------------------------------------------------------ */
api_base as (
    select
        r.dt,
        m.cd_ref,
        r.cnt
    from api_request r
    left join api_mapping m on r.pvsn_api_no = m.api_no),

/* ------------------------------------------------------------
 * 일자별 교통수단 집계
 * ------------------------------------------------------------ */
daily as (
    select
        c.dt,
        /* 철도 = 열차 + 도시철도 */
        coalesce(
            SUM(a.cnt)
            filter(where a.cd_ref in('13', '14')),0) as rail_cnt,
        /* PM */
        coalesce(
            SUM(a.cnt)
            filter(where a.cd_ref = '17'),0) as pm_cnt,
        /* 항공 */
        coalesce(
            SUM(a.cnt)
            filter(where a.cd_ref = '11'),0) as air_cnt,
        /* 고속 + 시외버스 */
        coalesce(
            SUM(a.cnt)
            filter(where a.cd_ref in('1601', '1602')),0) as bus_cnt
    from calendar c
    left join api_base a on c.dt = a.dt
    group by c.dt),

/* ------------------------------------------------------------
 * 소계 계산
 * ------------------------------------------------------------ */
daily_result as (
    select
        dt,
        rail_cnt,
        pm_cnt,
        air_cnt,
        bus_cnt,
        rail_cnt
        + pm_cnt
        + air_cnt
        + bus_cnt as total_cnt
    from daily),
/* ------------------------------------------------------------
 * 일별 + 합계 + 평균
 * ------------------------------------------------------------ */
report as (
    /* 일자별 */
    select
        1 as sort_no,
        dt as sort_dt,
        to_char(dt, 'YYYY-MM-DD') || ' ('
        || (array['일','월','화','수','목','금','토'])[extract(DOW from dt)::int + 1]
        || '요일)' as ymd,
        rail_cnt::numeric as rail_cnt,
        pm_cnt::numeric as pm_cnt,
        air_cnt::numeric as air_cnt,
        bus_cnt::numeric as bus_cnt,
        total_cnt::numeric as total_cnt
    from daily_result union all
    /* 합계 */
    select
        2,
        null,
        '합계',
        SUM(rail_cnt),
        SUM(pm_cnt),
        SUM(air_cnt),
        SUM(bus_cnt),
        SUM(total_cnt)
    from daily_result union all
    /* 평균 */
    select
        3,
        null,
        '평균',
        ROUND(AVG(rail_cnt), 1),
        ROUND(AVG(pm_cnt), 1),
        ROUND(AVG(air_cnt), 1),
        ROUND(AVG(bus_cnt), 1),
        ROUND(AVG(total_cnt), 1) from daily_result)

/* ============================================================
 * 최종 출력
 * ============================================================ */
select
    ymd       as "일자",
    rail_cnt  as "철도",
    pm_cnt    as "PM",
    air_cnt   as "항공",
    bus_cnt   as "고속·시외",
    total_cnt as "소계"
from report
order by sort_no, sort_dt;