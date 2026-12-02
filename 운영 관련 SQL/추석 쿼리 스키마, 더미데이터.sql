/* ============================================================
   0. 초기화
   ============================================================ */

DROP SCHEMA IF EXISTS kmaas CASCADE;

CREATE SCHEMA kmaas;


/* ============================================================
   1. 결제 기본 테이블
   ============================================================ */

CREATE TABLE kmaas.t_inp_dlngp1 (
    dlng_no           varchar(30) PRIMARY KEY,
    stlm_dmnd_dt      timestamp,
    stlm_rslt_trsm_dt timestamp,

    trnp_mean_cd      varchar(10),
    stlm_prcs_cd      varchar(10),

    trco_mng_no       varchar(20),
    trco_mbr_telno    varchar(20),

    dlng_group_no     varchar(30),

    /* PM */
    pm_id             varchar(50),

    /* 일반 결제 금액 */
    stlm_amt          numeric(15, 0),

    /* 시외버스 거래 금액 */
    dlng_amt          numeric(15, 0)
);


/*
 PM 쿼리에서 schema 없이
 T_INP_DLNGP1을 사용하는 부분이 있어서
 테스트 편의를 위해 VIEW 생성
*/
CREATE VIEW t_inp_dlngp1 AS
SELECT *
FROM kmaas.t_inp_dlngp1;


/* ============================================================
   2. 코레일
   ============================================================ */

CREATE TABLE t_inp_rail_tkism1 (
    dlng_no  varchar(30),
    tkis_no  varchar(30)
);


CREATE TABLE t_inp_rail_tkisp1 (
    tkis_no            varchar(30),

    tkis_rc_amt        numeric(15, 0),

    tkis_rtrcn_yn      char(1),

    tkis_rtrcn_rc_amt  numeric(15, 0),

    tkis_rtrcn_fee     numeric(15, 0)
);


/* ============================================================
   3. 공항철도
   ============================================================ */

CREATE TABLE t_inp_arex_tkism1 (
    dlng_no varchar(30),
    tkis_no varchar(30)
);


CREATE TABLE t_inp_arex_tkisp1 (
    tkis_no         varchar(30),

    stlm_amt        numeric(15, 0),

    tkis_rtrcn_yn   char(1),

    tkis_rtrcn_amt  numeric(15, 0),

    tkis_rtrcn_fee  numeric(15, 0)
);


/* 공항철도 쿼리 INNER JOIN용 */
CREATE TABLE t_inp_dlng_groupm1 (
    dlng_group_no varchar(30) PRIMARY KEY
);


/* ============================================================
   4. 항공
   ============================================================ */

CREATE TABLE t_inp_flit_tkism1 (
    dlng_no  varchar(30),
    tkis_no  varchar(30),

    tkis_fee numeric(15, 0)
);


CREATE TABLE t_inp_flit_tkisp1 (
    tkis_no         varchar(30),

    tfare           numeric(15, 0),

    tkis_rtrcn_yn   char(1),

    tkis_rtrcn_fee  numeric(15, 0)
);


/* ============================================================
   5. 시외버스
   ============================================================ */

CREATE TABLE t_inp_icbs_tkism1 (
    dlng_no varchar(30),
    tkis_no varchar(30)
);


CREATE TABLE t_inp_icbs_tkisp1 (
    tkis_no         varchar(30),

    tkis_rtrcn_yn   char(1),

    /* 환불 금액 */
    frnd_amt        numeric(15, 0),

    /* 취소 수수료 */
    tkis_rtrcn_fee  numeric(15, 0)
);


/* ============================================================
   6. PM API 응답 테이블
   ============================================================ */

CREATE TABLE t_dsd_plco_rspnsd_apil1 (
    rspns_cd                varchar(10),

    pvsn_api_no             varchar(30),

    rspns_psvn_dtl_dsctn    text,

    rspns_pvsn_dt           timestamp
);

/* ============================================================
   7. 코레일 더미데이터
   ============================================================ */


/* ------------------------------------------------------------
   09/24

   정상 결제
   2좌석
   60,000원
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mng_no,
    trco_mbr_telno
)
VALUES (
    'R100',
    '2026-09-24 10:00:00',
    '2026-09-24 10:01:00',
    '13',
    '01',
    'OP003',
    '01011111111'
);


INSERT INTO t_inp_rail_tkism1
VALUES
    ('R100', 'RT100');


INSERT INTO t_inp_rail_tkisp1
VALUES
    ('RT100', 30000, 'N', 0, 0),
    ('RT100', 30000, 'N', 0, 0);


/* ------------------------------------------------------------
   09/25

   2좌석 80,000원
   그중 1좌석 40,000원 취소

   최종
   1건 / 40,000원
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mng_no,
    trco_mbr_telno
)
VALUES (
    'R101',
    '2026-09-25 11:00:00',
    '2026-09-25 11:01:00',
    '13',
    '01',
    'OP003',
    '01022222222'
);


INSERT INTO t_inp_rail_tkism1
VALUES
    ('R101', 'RT101');


INSERT INTO t_inp_rail_tkisp1
VALUES
    ('RT101', 40000, 'N', 0,     0),
    ('RT101', 40000, 'Y', 40000, 0);


/* ------------------------------------------------------------
   09/26

   테스트 사용자
   전액 취소 + 취소수수료 0

   → 통계에서 완전히 제외되어야 함
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mng_no,
    trco_mbr_telno
)
VALUES (
    'R102',
    '2026-09-26 12:00:00',
    '2026-09-26 12:01:00',
    '13',
    '01',
    'OP003',

    /* proj_mbr에 존재하는 테스트 번호 */
    '01099992222'
);


INSERT INTO t_inp_rail_tkism1
VALUES
    ('R102', 'RT102');


INSERT INTO t_inp_rail_tkisp1
VALUES
    ('RT102', 25000, 'Y', 25000, 0);


/* ------------------------------------------------------------
   09/29

   정상 1건
   45,000원
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mng_no,
    trco_mbr_telno
)
VALUES (
    'R103',
    '2026-09-29 09:00:00',
    '2026-09-29 09:01:00',
    '13',
    '01',
    'OP015',
    '01033333333'
);


INSERT INTO t_inp_rail_tkism1
VALUES
    ('R103', 'RT103');


INSERT INTO t_inp_rail_tkisp1
VALUES
    ('RT103', 45000, 'N', 0, 0);

/* ============================================================
   8. 공항철도
   ============================================================ */

INSERT INTO t_inp_dlng_groupm1
VALUES
    ('GRP001'),
    ('GRP002');


/* ------------------------------------------------------------
   09/24
   1건 / 10,000원
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    stlm_prcs_cd,
    trco_mng_no,
    trco_mbr_telno,
    dlng_group_no
)
VALUES (
    'A100',
    '2026-09-24 13:00:00',
    '2026-09-24 13:01:00',
    '01',
    'OP012',
    '01044444444',
    'GRP001'
);


INSERT INTO t_inp_arex_tkism1
VALUES
    ('A100', 'AT100');


INSERT INTO t_inp_arex_tkisp1
VALUES
    ('AT100', 10000, 'N', 0, 0);


/* ------------------------------------------------------------
   09/28

   2좌석 = 18,000원
   1좌석 취소 = 9,000원

   결과
   1건 / 9,000원
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    stlm_prcs_cd,
    trco_mng_no,
    trco_mbr_telno,
    dlng_group_no
)
VALUES (
    'A101',
    '2026-09-28 14:00:00',
    '2026-09-28 14:01:00',
    '01',
    'OP012',
    '01055555555',
    'GRP002'
);


INSERT INTO t_inp_arex_tkism1
VALUES
    ('A101', 'AT101');


INSERT INTO t_inp_arex_tkisp1
VALUES
    ('AT101', 9000, 'N', 0,    0),
    ('AT101', 9000, 'Y', 9000, 0);

/* ============================================================
   9. PM
   ============================================================ */


/* ------------------------------------------------------------
   PM001
   킥보드
   ------------------------------------------------------------ */

INSERT INTO t_dsd_plco_rspnsd_apil1
VALUES (
    '200',
    'PL103001',

    '{
        "tripId": "PM001",
        "vehicle": {
            "vehicleTypeId": "10"
        }
    }',

    '2026-09-24 15:00:00'
);


/* ------------------------------------------------------------
   PM002
   자전거

   vehicleTypeId = 18
   ------------------------------------------------------------ */

INSERT INTO t_dsd_plco_rspnsd_apil1
VALUES (
    '200',
    'PL105001',

    '{
        "tripId": "PM002",
        "vehicle": {
            "vehicleTypeId": "18"
        }
    }',

    '2026-09-24 16:00:00'
);


/* ------------------------------------------------------------
   09/24

   킥보드 2,500
   자전거 1,800
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    pm_id,
    stlm_amt
)
VALUES
(
    'P100',
    '2026-09-24 15:05:00',
    '17',
    '01',
    'PM001',
    2500
),
(
    'P101',
    '2026-09-24 16:05:00',
    '17',
    '01',
    'PM002',
    1800
);


/* ------------------------------------------------------------
   09/25 킥보드
   ------------------------------------------------------------ */

INSERT INTO t_dsd_plco_rspnsd_apil1
VALUES (
    '200',
    'PL103001',

    '{
        "tripId": "PM003",
        "vehicle": {
            "vehicleTypeId": "10"
        }
    }',

    '2026-09-25 10:00:00'
);


INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    pm_id,
    stlm_amt
)
VALUES (
    'P102',
    '2026-09-25 10:05:00',
    '17',
    '01',
    'PM003',
    3000
);


/* ------------------------------------------------------------
   09/26 자전거
   ------------------------------------------------------------ */

INSERT INTO t_dsd_plco_rspnsd_apil1
VALUES (
    '200',
    'PL105001',

    '{
        "tripId": "PM004",
        "vehicle": {
            "vehicleTypeId": "18"
        }
    }',

    '2026-09-26 10:00:00'
);


INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    pm_id,
    stlm_amt
)
VALUES (
    'P103',
    '2026-09-26 10:05:00',
    '17',
    '01',
    'PM004',
    2000
);


/* ------------------------------------------------------------
   09/28
   킥보드 + 자전거
   ------------------------------------------------------------ */

INSERT INTO t_dsd_plco_rspnsd_apil1
VALUES
(
    '200',
    'PL103001',

    '{
        "tripId": "PM005",
        "vehicle": {
            "vehicleTypeId": "10"
        }
    }',

    '2026-09-28 10:00:00'
),
(
    '200',
    'PL105001',

    '{
        "tripId": "PM006",
        "vehicle": {
            "vehicleTypeId": "18"
        }
    }',

    '2026-09-28 11:00:00'
);


INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    pm_id,
    stlm_amt
)
VALUES
(
    'P104',
    '2026-09-28 10:05:00',
    '17',
    '01',
    'PM005',
    3500
),
(
    'P105',
    '2026-09-28 11:05:00',
    '17',
    '01',
    'PM006',
    2200
);

/* ============================================================
   10. 항공
   ============================================================ */


/* ------------------------------------------------------------
   09/24

   운임 50,000
   발권 수수료 5,000

   결과 1건 / 55,000
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mbr_telno
)
VALUES (
    'F100',
    '2026-09-24 17:00:00',
    '2026-09-24 17:01:00',
    '11',
    '01',
    '01066666666'
);


INSERT INTO t_inp_flit_tkism1
VALUES (
    'F100',
    'FT100',
    5000
);


INSERT INTO t_inp_flit_tkisp1
VALUES (
    'FT100',
    50000,
    'N',
    0
);


/* ------------------------------------------------------------
   09/25

   2좌석
   운임 각 40,000
   수수료 5,000

   seat_amt = 85,000

   1좌석 취소
   취소수수료 = 5,000

   rtrcn_amt =
   40,000 - 5,000 = 35,000

   결과 금액
   85,000 - 35,000 = 50,000
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mbr_telno
)
VALUES (
    'F101',
    '2026-09-25 17:00:00',
    '2026-09-25 17:01:00',
    '11',
    '01',
    '01077777777'
);


INSERT INTO t_inp_flit_tkism1
VALUES (
    'F101',
    'FT101',
    5000
);


INSERT INTO t_inp_flit_tkisp1
VALUES
(
    'FT101',
    40000,
    'N',
    0
),
(
    'FT101',
    40000,
    'Y',
    5000
);


/* ------------------------------------------------------------
   09/29

   60,000 + 수수료 10,000
   = 70,000
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mbr_telno
)
VALUES (
    'F102',
    '2026-09-29 15:00:00',
    '2026-09-29 15:01:00',
    '11',
    '01',
    '01088888888'
);


INSERT INTO t_inp_flit_tkism1
VALUES (
    'F102',
    'FT102',
    10000
);


INSERT INTO t_inp_flit_tkisp1
VALUES (
    'FT102',
    60000,
    'N',
    0
);

/* ============================================================
   11. 시외버스
   ============================================================ */


/* ------------------------------------------------------------
   09/24

   2좌석
   거래금액 30,000
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mbr_telno,
    dlng_amt
)
VALUES (
    'B100',
    '2026-09-24 18:00:00',
    '2026-09-24 18:01:00',
    '16',
    '01',
    '01012121212',
    30000
);


INSERT INTO t_inp_icbs_tkism1
VALUES (
    'B100',
    'BT100'
);


INSERT INTO t_inp_icbs_tkisp1
VALUES
(
    'BT100',
    'N',
    0,
    0
),
(
    'BT100',
    'N',
    0,
    0
);


/* ------------------------------------------------------------
   09/25

   1좌석 전체 취소
   결제 15,000

   환불 12,000
   수수료 3,000

   결과
   좌석수 = 0
   금액 = 3,000
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mbr_telno,
    dlng_amt
)
VALUES (
    'B101',
    '2026-09-25 18:00:00',
    '2026-09-25 18:01:00',
    '16',
    '01',
    '01013131313',
    15000
);


INSERT INTO t_inp_icbs_tkism1
VALUES (
    'B101',
    'BT101'
);


INSERT INTO t_inp_icbs_tkisp1
VALUES (
    'BT101',
    'Y',
    12000,
    3000
);


/* ------------------------------------------------------------
   09/26

   정상 1건
   12,000원
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mbr_telno,
    dlng_amt
)
VALUES (
    'B102',
    '2026-09-26 18:00:00',
    '2026-09-26 18:01:00',
    '16',
    '01',
    '01014141414',
    12000
);


INSERT INTO t_inp_icbs_tkism1
VALUES (
    'B102',
    'BT102'
);


INSERT INTO t_inp_icbs_tkisp1
VALUES (
    'BT102',
    'N',
    0,
    0
);


/* ------------------------------------------------------------
   09/28

   2좌석
   결제금액 40,000

   1좌석 취소
   환불 18,000

   결과
   1건 / 22,000
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mbr_telno,
    dlng_amt
)
VALUES (
    'B103',
    '2026-09-28 18:00:00',
    '2026-09-28 18:01:00',
    '16',
    '01',
    '01015151515',
    40000
);


INSERT INTO t_inp_icbs_tkism1
VALUES (
    'B103',
    'BT103'
);


INSERT INTO t_inp_icbs_tkisp1
VALUES
(
    'BT103',
    'N',
    0,
    0
),
(
    'BT103',
    'Y',
    18000,
    2000
);


/* ------------------------------------------------------------
   09/29

   테스트 사용자
   1건 전체취소 + 수수료 0

   → 통계 제외
   ------------------------------------------------------------ */

INSERT INTO kmaas.t_inp_dlngp1 (
    dlng_no,
    stlm_dmnd_dt,
    stlm_rslt_trsm_dt,
    trnp_mean_cd,
    stlm_prcs_cd,
    trco_mbr_telno,
    dlng_amt
)
VALUES (
    'B104',
    '2026-09-29 18:00:00',
    '2026-09-29 18:01:00',
    '16',
    '01',

    '01099992222',

    20000
);


INSERT INTO t_inp_icbs_tkism1
VALUES (
    'B104',
    'BT104'
);


INSERT INTO t_inp_icbs_tkisp1
VALUES (
    'BT104',
    'Y',
    20000,
    0
);