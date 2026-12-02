-- 정류장

CREATE TABLE kya_busstn (
	rte_id varchar(30) NULL, -- 노선ID
	bus_nm varchar(30) NULL, -- 버스번호
	city_nm varchar(50) NULL, -- 지역
	k_seq varchar(30) NULL, -- 카카오_순번
	k_stn_id varchar(30) NULL, -- 카카오_정류장번호
	k_stn_nm varchar(100) NULL, -- 카카오_정류장명
	n_seq varchar(30) NULL, -- 네이버_순번
	n_stn_id varchar(30) NULL, -- 네이버_정류장번호
	n_stn_nm varchar(100) NULL, -- 네이버_정류장명
	t_rte_id varchar(30) NULL, -- TAGO_버스ID
	t_seq varchar(30) NULL, -- TAGO_순번
	t_stn_id varchar(30) NULL, -- TAGO_정류장번호
	t_stn_nm varchar(100) NULL, -- TAGO_정류장명
	cmp_rslt varchar(30) NULL -- 비교결과
);

-- Column comments

COMMENT ON COLUMN kya_busstn.rte_id IS '노선ID';
COMMENT ON COLUMN kya_busstn.bus_nm IS '버스번호';
COMMENT ON COLUMN kya_busstn.city_nm IS '지역';
COMMENT ON COLUMN kya_busstn.k_seq IS '카카오_순번';
COMMENT ON COLUMN kya_busstn.k_stn_id IS '카카오_정류장번호';
COMMENT ON COLUMN kya_busstn.k_stn_nm IS '카카오_정류장명';
COMMENT ON COLUMN kya_busstn.n_seq IS '네이버_순번';
COMMENT ON COLUMN kya_busstn.n_stn_id IS '네이버_정류장번호';
COMMENT ON COLUMN kya_busstn.n_stn_nm IS '네이버_정류장명';
COMMENT ON COLUMN kya_busstn.t_rte_id IS 'TAGO_버스ID';
COMMENT ON COLUMN kya_busstn.t_seq IS 'TAGO_순번';
COMMENT ON COLUMN kya_busstn.t_stn_id IS 'TAGO_정류장번호';
COMMENT ON COLUMN kya_busstn.t_stn_nm IS 'TAGO_정류장명';
COMMENT ON COLUMN kya_busstn.cmp_rslt IS '비교결과';


-- 노선항목

CREATE TABLE kya_busitem (
	rte_id varchar(20) NULL, -- 노선ID
	bus_nmdb varchar(100) NULL, -- 버스번호
	cty_cd varchar(10) NULL, -- 지역코드
	cty_nm varchar(30) NULL, -- 지역
	n_src varchar(100) NULL, -- 네이버_제공처
	n_bustp varchar(30) NULL, -- 네이버_버스유형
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
	k_bustp varchar(30) NULL, -- 카카오_버스유형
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
	t_bustp varchar(30) NULL, -- TAGO_버스유형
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
	cmp_rslt varchar(200) NULL -- TAGO_시간_보완출처
);

-- Column comments

COMMENT ON COLUMN kya_busitem.rte_id IS '노선ID';
COMMENT ON COLUMN kya_busitem.bus_nmdb IS '버스번호';
COMMENT ON COLUMN kya_busitem.cty_cd IS '지역코드';
COMMENT ON COLUMN kya_busitem.cty_nm IS '지역';
COMMENT ON COLUMN kya_busitem.n_src IS '네이버_제공처';
COMMENT ON COLUMN kya_busitem.n_bustp IS '네이버_버스유형';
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
COMMENT ON COLUMN kya_busitem.k_bustp IS '카카오_버스유형';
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
COMMENT ON COLUMN kya_busitem.t_bustp IS 'TAGO_버스유형';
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
COMMENT ON COLUMN kya_busitem.cmp_rslt IS 'TAGO_시간_보완출처';

------------

/*
1.통계 sql작성(ppt설명)
2.다른차이 

1. 마을버스 통계
  -없는 마을버스 리스트
  
2. 노선항목
   - 시간표(첫차,막차) 비교
   - 노선비교시 차이나는 사항
   - 제공하지 않는노선이 있나(k만제공,n만제공,T만제공)
   
3. 정류장 
   -정류장 비교해서 다른것(번호,정류장명,정류장번호) => 노선번호 0처리
   -중앙차로 통계
   -   
 */