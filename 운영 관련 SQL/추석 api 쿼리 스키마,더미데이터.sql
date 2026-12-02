/* ============================================================
   API 조회 건수 검증용

   기존 kmaas 스키마 사용
   ============================================================ */

SET search_path TO kmaas, public;


/* ============================================================
   1. 교통수단 코드
   ============================================================ */

CREATE TABLE kmaas.t_dsd_trnp_meanc1 (

    trnp_mean_cd varchar(20) PRIMARY KEY,
    trnp_mean_nm varchar(100)
);


/* ============================================================
   2. API 관리
   ============================================================ */

CREATE TABLE kmaas.t_api_apim1 (

    api_no       varchar(30) PRIMARY KEY,
    trnp_mean_cd varchar(20)
);


/* ============================================================
   3. API 요청 로그
   ============================================================ */

CREATE TABLE kmaas.t_dsd_plco_dmnd_apil1 (

    dmnd_rcpt_dt timestamp,
    pvsn_api_no varchar(30)
);

INSERT INTO kmaas.t_dsd_trnp_meanc1 (
    trnp_mean_cd,
    trnp_mean_nm
)
VALUES
    ('11',   '항공'),
    ('13',   '열차'),
    ('14',   '도시철도'),
    ('15',   '시내버스'),
    ('17',   'PM'),
    ('19',   '택시'),
    ('20',   'DRT'),
    ('1601', '시외버스'),
    ('1602', '고속버스');

INSERT INTO kmaas.t_dsd_trnp_meanc1 (
    trnp_mean_cd,
    trnp_mean_nm
)
VALUES
    ('1101', '항공 상세'),
    ('1301', '열차 상세'),
    ('1401', '도시철도 상세'),
    ('1501', '시내버스 상세'),
    ('1701', 'PM 상세'),
    ('1901', '택시 상세'),
    ('2001', 'DRT 상세');

INSERT INTO kmaas.t_api_apim1 (
    api_no,
    trnp_mean_cd
)
VALUES
    ('API_AIR',       '1101'),

    ('API_TRAIN',     '1301'),
    ('API_CITYRAIL',  '1401'),

    ('API_PM',        '1701'),

    ('API_INTERCITY', '1601'),
    ('API_EXPRESS',   '1602'),

    ('API_CITYBUS',   '1501'),
    ('API_TAXI',      '1901'),
    ('API_DRT',       '2001');

WITH dummy_count (
    dt,
    api_no,
    cnt
) AS (

    VALUES

    /* 09/24 */
    ('2026-09-24'::date, 'API_TRAIN',      5),
    ('2026-09-24'::date, 'API_CITYRAIL',   3),
    ('2026-09-24'::date, 'API_PM',         4),
    ('2026-09-24'::date, 'API_AIR',        2),
    ('2026-09-24'::date, 'API_EXPRESS',    3),
    ('2026-09-24'::date, 'API_INTERCITY',  2),

    /* 09/25 */
    ('2026-09-25'::date, 'API_TRAIN',      10),
    ('2026-09-25'::date, 'API_CITYRAIL',    2),
    ('2026-09-25'::date, 'API_PM',          5),
    ('2026-09-25'::date, 'API_AIR',         3),
    ('2026-09-25'::date, 'API_EXPRESS',     4),
    ('2026-09-25'::date, 'API_INTERCITY',   3),

    /* 09/26 */
    ('2026-09-26'::date, 'API_CITYRAIL',    4),
    ('2026-09-26'::date, 'API_PM',          2),
    ('2026-09-26'::date, 'API_AIR',         1),
    ('2026-09-26'::date, 'API_INTERCITY',   6),

    /* 09/27은 보고 대상 호출 없음 */

    /* 09/28 */
    ('2026-09-28'::date, 'API_TRAIN',       7),
    ('2026-09-28'::date, 'API_CITYRAIL',    1),
    ('2026-09-28'::date, 'API_PM',          6),
    ('2026-09-28'::date, 'API_AIR',         4),
    ('2026-09-28'::date, 'API_EXPRESS',     5),
    ('2026-09-28'::date, 'API_INTERCITY',   5),

    /* 09/29 */
    ('2026-09-29'::date, 'API_TRAIN',       3),
    ('2026-09-29'::date, 'API_CITYRAIL',    2),
    ('2026-09-29'::date, 'API_PM',          1),
    ('2026-09-29'::date, 'API_AIR',         2),
    ('2026-09-29'::date, 'API_EXPRESS',     1),
    ('2026-09-29'::date, 'API_INTERCITY',   4)
)

INSERT INTO kmaas.t_dsd_plco_dmnd_apil1 (
    dmnd_rcpt_dt,
    pvsn_api_no
)

SELECT
    dc.dt
        + time '10:00:00'
        + ((g.no - 1) * interval '1 minute'),

    dc.api_no

FROM dummy_count dc

CROSS JOIN LATERAL
    generate_series(1, dc.cnt) AS g(no);
