/* ==========================================================
   추석 연휴 일자별 결제 현황

   :st_ymd = 시작일 (예: 20260924)
   :et_ymd = 종료일 (예: 20260929)

   최종 결과
   ----------------------------------------------------------
   일자
   철도 건수 / 금액
   킥보드 건수 / 금액
   자전거 건수 / 금액
   항공 건수 / 금액
   시외버스 건수 / 금액
   소계 건수 / 금액

   + 합계
   + 평균
   ========================================================== */

with params as (
    select
        to_date(:st_ymd::text, 'YYYYMMDD') as st_dt,
        to_date(:et_ymd::text, 'YYYYMMDD') as et_dt),
proj_mbr(prj_mbr_nm, prj_mbr_tel) as (
    values
        ('신해창',   '01025999955'),
        ('하현수',   '01054954838'),
        ('이성준',   '01071245325'),
        ('김민수',   '01090654851'),
        ('김영광',   '01042334900'),
        ('나세희',   '01037134606'),
        ('황호현',   '01024710980'),
        ('조윤호',   '01084273549'),
        ('김상빈',   '01071343835'),
        ('박태진',   '01020585675'),
        ('이영록',   '01034212262'),
        ('피터파커', '01043211234'),
        ('곽도규',   '01059595959'),
        ('나스타',   '01047474747'),
        ('testUser', '01099992222'),
        ('서민규',   '01098130679')),

/* ==========================================================
   조회기간 날짜 생성

   거래가 없는 날도 0건으로 나오게 하기 위해 사용
   ========================================================== */

calendar as (
    select
        generate_series(
            (select st_dt from params),
            (select et_dt from params),
            interval '1 day'
        )::date as dt),

/* ==========================================================
   1. 코레일 티켓
   ========================================================== */

korail_ticket as (
    select
        m.dlng_no,
        COUNT(*) as seat_cnt,
        SUM(p.tkis_rc_amt) as seat_amt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then 1 else 0 end) as rtrcn_cnt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then coalesce(p.tkis_rtrcn_rc_amt, 0) else 0 end) as rtrcn_amt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then coalesce(p.tkis_rtrcn_fee, 0) else 0 end) as rtrcn_fee
    from T_INP_RAIL_TKISM1 m
    join T_INP_RAIL_TKISP1 p on m.tkis_no = p.tkis_no
    group by m.dlng_no),

/* ==========================================================
   2. 코레일 일별
   ========================================================== */

korail as (
    select
        a.stlm_dmnd_dt::date as dt,
        SUM(coalesce(tk.seat_cnt, 0) - coalesce(tk.rtrcn_cnt, 0)) as cnt,
        SUM(coalesce(tk.seat_amt, 0) - coalesce(tk.rtrcn_amt, 0)) as amt
    from kmaas.t_inp_dlngp1 a
    left join korail_ticket tk on a.dlng_no = tk.dlng_no
    left join proj_mbr c on a.trco_mbr_telno = c.prj_mbr_tel
    cross join params p
    where a.stlm_dmnd_dt >= p.st_dt
      and a.stlm_dmnd_dt < p.et_dt + interval '1 day'
      and a.stlm_dmnd_dt >= to_timestamp('202401020000', 'YYYYMMDDHH24MI')
      and a.trnp_mean_cd = '13'
      and a.stlm_prcs_cd = '01'
      and a.trco_mng_no in ('OP003', 'OP015')
      /* 프로젝트 관계자의 완전취소 테스트건 제외 */
      and not coalesce(
            c.prj_mbr_tel is not null
            and tk.seat_cnt = tk.rtrcn_cnt
            and tk.rtrcn_fee = 0,
            false)
	group by a.stlm_dmnd_dt::date),

/* ==========================================================
   3. 공항철도 티켓
   ========================================================== */

arex_ticket as (
    select
        m.dlng_no,
        COUNT(*) as seat_cnt,
        SUM(p.stlm_amt) as seat_amt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then 1 else 0 end) as rtrcn_cnt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then COALESCE(p.tkis_rtrcn_amt, 0) else 0 end) as rtrcn_amt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then COALESCE(p.tkis_rtrcn_fee, 0) else 0 end) as rtrcn_fee
    from T_INP_AREX_TKISM1 m
    join T_INP_AREX_TKISP1 p on m.tkis_no = p.tkis_no
    group by m.dlng_no),

/* ==========================================================
   4. 공항철도 일별
   ========================================================== */
arex as (
    select
        a.stlm_dmnd_dt::date as dt,
        SUM(COALESCE(tk.seat_cnt, 0) - COALESCE(tk.rtrcn_cnt, 0)) as cnt,
        SUM(COALESCE(tk.seat_amt, 0) - COALESCE(tk.rtrcn_amt, 0)) as amt
    from kmaas.t_inp_dlngp1 a
    left join arex_ticket tk on a.dlng_no = tk.dlng_no
    left join proj_mbr c on a.trco_mbr_telno = c.prj_mbr_tel
    inner join T_INP_DLNG_GROUPM1 d on a.dlng_group_no = d.dlng_group_no
    cross join params p
    where a.stlm_dmnd_dt >= p.st_dt
      and a.stlm_dmnd_dt < p.et_dt + interval '1 day'
      and a.stlm_dmnd_dt >= to_timestamp('202401020000', 'YYYYMMDDHH24MI')
      and a.stlm_prcs_cd = '01'
      and a.trco_mng_no = 'OP012'
      and not coalesce(
            c.prj_mbr_tel is not null
            and tk.seat_cnt = tk.rtrcn_cnt
            and tk.rtrcn_fee = 0, false)
    group by a.stlm_dmnd_dt::date),
/* ==========================================================
   5. PM 차량 종류

   vehicleTypeId = 18 → 자전거
   그 외              → 킥보드
   ========================================================== */
pm_vehicle as (
    select distinct
        rspns_psvn_dtl_dsctn::json ->> 'tripId' as rung_idno,
        rspns_psvn_dtl_dsctn::json -> 'vehicle' ->> 'vehicleTypeId' as vehicle_type
    from T_DSD_PLCO_RSPNSD_APIL1 a
    cross join params p
    where rspns_cd in ('200', '201')
      and pvsn_api_no in ('PL103001', 'PL105001', 'PL103002')
      and rspns_psvn_dtl_dsctn::json -> 'vehicle' ->> 'vehicleTypeId' is not null
      and rspns_pvsn_dt >= p.st_dt
      and rspns_pvsn_dt < p.et_dt + interval '1 day'),

/* ==========================================================
   6. PM 일별 결제
   ========================================================== */

pm as (
    select
        inp.stlm_dmnd_dt::date as dt,
        case when jt.vehicle_type = '18' then '자전거' else '킥보드' end as pm_type,
        COUNT(*) as cnt,
        SUM(COALESCE(inp.stlm_amt, 0)) as amt
    from T_INP_DLNGP1 inp
    left join pm_vehicle jt on inp.pm_id = jt.rung_idno
    cross join params p
    where inp.stlm_dmnd_dt >= p.st_dt
      and inp.stlm_dmnd_dt < p.et_dt + interval '1 day'
      and inp.trnp_mean_cd = '17'
      and inp.stlm_prcs_cd = '01'
    group by inp.stlm_dmnd_dt::date,
        case when jt.vehicle_type = '18' then '자전거' else '킥보드' end),

/* ==========================================================
   7. 항공 티켓
   ========================================================== */

air_ticket as (
    select
        m.dlng_no,
        COUNT(*) as seat_cnt,
        coalesce(sum(p.tfare), 0) + coalesce(max(m.tkis_fee), 0) as seat_amt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then 1 else 0 end) as rtrcn_cnt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then coalesce(p.tfare, 0) - coalesce(p.tkis_rtrcn_fee, 0)
                else 0 end) as rtrcn_amt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then coalesce(
                         p.tkis_rtrcn_fee, 0) else 0 end) as rtrcn_fee
    from T_INP_FLIT_TKISM1 m
    join T_INP_FLIT_TKISP1 p on m.tkis_no = p.tkis_no
    group by m.dlng_no),

/* ==========================================================
   8. 항공 일별
   ========================================================== */

air as (
    select a.stlm_dmnd_dt::date as dt,
        SUM(coalesce(tk.seat_cnt, 0) - coalesce(tk.rtrcn_cnt, 0)) as cnt,
        SUM(coalesce(tk.seat_amt, 0) - coalesce(tk.rtrcn_amt, 0)) as amt
    from kmaas.t_inp_dlngp1 a
    left join air_ticket tk on a.dlng_no = tk.dlng_no
    left join proj_mbr c on a.trco_mbr_telno = c.prj_mbr_tel
    cross join params p
    where a.stlm_dmnd_dt >= p.st_dt
      and a.stlm_dmnd_dt < p.et_dt + interval '1 day'
      and a.stlm_dmnd_dt >= to_timestamp('202401020000', 'YYYYMMDDHH24MI')
      and a.trnp_mean_cd = '11'
      and a.stlm_prcs_cd = '01'
      and not coalesce(c.prj_mbr_tel is not null
            and tk.seat_cnt = tk.rtrcn_cnt
            and tk.rtrcn_fee = 0, false)
    group by a.stlm_dmnd_dt::date),

/* ==========================================================
   9. 시외버스 티켓

   ★ 여기 한 부분만 원본 재확인 권장
   네가 적어준 쿼리에 rtrcn_amt 컬럼 부분이 빠져 있었음.

   현재는
   frnd_amt = 실제 환불금액
   tkis_rtrcn_fee = 취소수수료
   로 해석해서 작성.
   ========================================================== */

bus_ticket as (
    select
        m.dlng_no,
        COUNT(*) as seat_cnt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then 1 else 0 end) as rtrcn_cnt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then coalesce(p.frnd_amt, 0) else 0 end) as rtrcn_amt,
        SUM(case when p.tkis_rtrcn_yn = 'Y' then coalesce(p.tkis_rtrcn_fee, 0) else 0 end) as rtrcn_fee
    from T_INP_ICBS_TKISM1 m
    join T_INP_ICBS_TKISP1 p on m.tkis_no = p.tkis_no
    group by m.dlng_no),

/* ==========================================================
   10. 시외버스 일별

   원본처럼 결제 금액은
   t_inp_dlngp1.dlng_amt 사용
   ========================================================== */

bus as (
    select
        a.stlm_dmnd_dt::date as dt,
        SUM(coalesce(tk.seat_cnt, 0) - coalesce(tk.rtrcn_cnt, 0)) as cnt,
        SUM(coalesce(a.dlng_amt, 0) - coalesce(tk.rtrcn_amt, 0)) as amt
    from kmaas.t_inp_dlngp1 a
    left join bus_ticket tk on a.dlng_no = tk.dlng_no
    left join proj_mbr c on a.trco_mbr_telno = c.prj_mbr_tel
    cross join params p
    where a.stlm_dmnd_dt >= p.st_dt
      and a.stlm_dmnd_dt < p.et_dt + interval '1 day'
      and a.trnp_mean_cd = '16'
      and a.stlm_prcs_cd = '01'
      and not coalesce(
            c.prj_mbr_tel is not null
            and tk.seat_cnt = tk.rtrcn_cnt
            and tk.rtrcn_fee = 0, false)
    group by a.stlm_dmnd_dt::date),

/* ==========================================================
   11. 모든 교통수단을 동일한 형태로 통합
   ========================================================== */

transport as (
    /* 코레일 */
    select
        dt,
        '철도' as category,
        '코레일' as detail,
        cnt,
        amt
    from korail union all
    /* 공항철도 */
    select
        dt,
        '철도',
        '공항철도',
        cnt,
        amt
    from arex union all
    /* PM */
    select
        dt,
        'PM',
        pm_type,
        cnt,
        amt
    from pm union all
    /* 항공 */
    select
        dt,
        '항공',
        '항공',
        cnt,
        amt
    from air union all
    /* 시외버스 */
    select
        dt,
        '시외버스',
        '시외버스',
        cnt,
        amt
    from bus),

/* ==========================================================
   12. 사진의 결제요약 형태로 가로 변환
   ========================================================== */

daily as (
    select
        c.dt,
        coalesce(-- 철도
            SUM(t.cnt)
            filter(where t.category = '철도'), 0) as rail_cnt,
        coalesce(
            SUM(t.amt)
            filter(where t.category = '철도'),0) as rail_amt,
        coalesce( -- 킥보드
            SUM(t.cnt)
            filter(where t.category = 'PM' and t.detail = '킥보드'), 0) as kickboard_cnt,
        coalesce(
            SUM(t.amt)
            filter(where t.category = 'PM' and t.detail = '킥보드'),0) as kickboard_amt,
        coalesce( -- 자전거
            SUM(t.cnt)
            filter(where t.category = 'PM' and t.detail = '자전거'), 0) as bicycle_cnt,
        coalesce(
            SUM(t.amt)
            filter(where t.category = 'PM' and t.detail = '자전거'), 0) as bicycle_amt,
        coalesce( -- 항공
            SUM(t.cnt)
            FILTER (where t.category = '항공'), 0) as air_cnt,
        coalesce(
            SUM(t.amt)
            filter(where t.category = '항공'), 0) as air_amt,
        /* --------------------
           시외버스
           -------------------- */
        coalesce(
            SUM(t.cnt)
            filter(where t.category = '시외버스'), 0) as bus_cnt,
        coalesce(
            SUM(t.amt)
            filter(where t.category = '시외버스'),0) as bus_amt
    from calendar c
    left join transport t
      on c.dt = t.dt
    group by c.dt),

/* ==========================================================
   13. 일별 + 소계 계산
   ========================================================== */

daily_result as (
    select
        dt,
        rail_cnt,
        rail_amt,
        kickboard_cnt,
        kickboard_amt,
        bicycle_cnt,
        bicycle_amt,
        air_cnt,
        air_amt,
        bus_cnt,
        bus_amt,
        rail_cnt
        + kickboard_cnt
        + bicycle_cnt
        + air_cnt
        + bus_cnt as total_cnt,
        rail_amt
        + kickboard_amt
        + bicycle_amt
        + air_amt
        + bus_amt as total_amt from daily),

/* ==========================================================
   14. 합계 / 평균 추가
   ========================================================== */

report as (
    /* 일자별 */
    select
        1 as sort_no,
        dt as sort_dt,
        to_char(dt, 'MM/DD') as dt_nm,
        rail_cnt::numeric,
        rail_amt::numeric,
        kickboard_cnt::numeric,
        kickboard_amt::numeric,
        bicycle_cnt::numeric,
        bicycle_amt::numeric,
        air_cnt::numeric,
        air_amt::numeric,
        bus_cnt::numeric,
        bus_amt::numeric,
        total_cnt::numeric,
        total_amt::numeric
    from daily_result union all
    /* 합계 */
    select
        2,
        null,
        '합계',
        SUM(rail_cnt),
        SUM(rail_amt),
        SUM(kickboard_cnt),
        SUM(kickboard_amt),
        SUM(bicycle_cnt),
        SUM(bicycle_amt),
        SUM(air_cnt),
        SUM(air_amt),
        SUM(bus_cnt),
        SUM(bus_amt),
        SUM(total_cnt),
        SUM(total_amt)
    from daily_result union all
    /* 평균 */
    select
        3,
        null,
        '평균',
        ROUND(AVG(rail_cnt), 1),
        ROUND(AVG(rail_amt), 0),
        ROUND(AVG(kickboard_cnt), 1),
        ROUND(AVG(kickboard_amt), 0),
        ROUND(AVG(bicycle_cnt), 1),
        ROUND(AVG(bicycle_amt), 0),
        ROUND(AVG(air_cnt), 1),
        ROUND(AVG(air_amt), 0),
        ROUND(AVG(bus_cnt), 1),
        ROUND(AVG(bus_amt), 0),
        ROUND(AVG(total_cnt), 1),
        ROUND(AVG(total_amt), 0)
    from daily_result)

/* ==========================================================
   최종 출력
   ========================================================== */

select
    dt_nm as "일자",
    rail_cnt as "철도 건수",
    rail_amt as "철도 금액",
    kickboard_cnt as "킥보드 건수",
    kickboard_amt as "킥보드 금액",
    bicycle_cnt as "자전거 건수",
    bicycle_amt as "자전거 금액",
    air_cnt as "항공 건수",
    air_amt as "항공 금액",
    bus_cnt as "시외버스 건수",
    bus_amt as "시외버스 금액",
    total_cnt as "소계 건수",
    total_amt as "소계 금액"
from report
order by sort_no, sort_dt;