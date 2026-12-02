-- 교통수단별 SQL

with proj_mbr as (
	select prj_mbr_info[2]::text prj_mbr_tel
		  ,prj_mbr_info[1]::text prj_mbr_nm
	from (
		select
			string_to_array()
				unnest(array[
					'신해창,01025999955'
				   ,'하현수,01054954838'
				   ,'이성준,01071245325'
				   ,'김민수,01090654851'
				   ,'김영광,01042334900'
				   ,'나세희,01037134606'
				   ,'황호현,01024710980'
				   ,'조윤호,01084273549'
				   ,'김상빈,01071343835'
				   ,'박태진,01020585675'
				   ,'이영록,01034212262'
				   ,'피터파커,01043211234'
				   ,'곽도규,01059595959'
				   ,'나스타,01047474747'
				   ,'testUser,01099992222'
				   ,'서민규,01098130679'
				])
				,','
			) prj_mbr_info
	) a
)
select case when tb.pos in (3,4,5) then 'PM' else m_name end "구분"
	  ,case when tb.pos in (3,4,5) then m_name end "상세구분"
	  ,tot_cnt "결제 좌석수"
	  ,TOT_AMT "결제 금액(원)"	
	  ,rtrcn_cnt "취소 좌석수"
	  ,rtrcn_amt "취소 금액(원)"
	  ,rslt_cnt "총 결제좌석"
	  ,rslt_amt "금액합계(원)"
from (
	select
		pos, TOT_CNT, TOT_AMT, rtrcn_cnt, rtrcn_amt
	   ,coalesce(TOT_CNT,0) - coalesce(rtrcn_cnt,0) rslt_cnt
	   ,coalesce(TOT_AMT,0) - coalesce(trtcn_amt,0) rslt_amt
	from (
		select
			case when vehicle_nm = "B" then 4 else 3 end pos
		   ,count(*) cnt
		   ,sum(use_list.stlm_amt) stlm_amt
		   ,null as rtrcn_cnt
		   ,null as rtrcn_amt
		from (
			select case when jt.vehicleType = '18' then 'B' else 'K' end vehicle_nm
				, inp.stlm_amt
			from t_INP_DLNGP1 inp
			  left join(select distinct rspns_psvn_dtl_dstn::json ->> 'tripId' as RUNG-IDNO
			  				, rspns_pvsn_dtl_dsctn::json -> 'vehicle' ->> 'vehicleTypeId' as vehicleType
			  			from T_DSD_PLCO_RSPNSD_APIL1 a
			  			where 1 = 1
			  				and rspns_cd in ('200', '201')
			  				and pvsn_api_no in ('PL103001', 'PL105001''PL103002')
			  				and rspns_pvsn_dtl_dsctn::json -> 'vehicle' ->> 'vehicleTypeId' is not null) jt
			  on (inp.pm_id = jt.RUNG_IDNO)
			  where 1 = 1
			  and inp.stlm_dmnd_dt >= to_timestamp(:st_ymd::text, 'yyyymmdd')
			  and inp.stlm_dmnd_dt <= to_timestamp(:et_ymd::text, 'yyyymmdd') + interval '1' day
			  and inp.trnp_mean_cd = '17'
			  and inp.stlm_prcs_cd = '01'
	) use_list
	group by vehicle_nm union all
	select 1 pos, sum(seat_cnt) as seat_cnt, sum(seat_amt) as seat_amt, sum(rtrcn_cnt) as rtrcn_cnt, sum,(rtrcn_amt) as rtrcn_amt
	from (
		select rung_end_tm, seat_cnt, seat_amt, rtrcn_cnt, rtrcn_amt
		from (
			select rung_end_tm, seat_cnt, seat_amt, rtrcn_cnt, rtrcn_amt
			from (
				select a.stlm_rslt_trsm_dt as rung_end_tm, tk.seat_cnt, tk.seat_amt, tk.rtrcn_cnt, tk.rtrcn_amt
					, case when c.prj_mbr_tel is not null and seat_cnt = rtrcn_cnt and rtrcn_fee = 0 then 'N' else 'Y' end chk
				from kmaas.t_inp_dlngp1 a
				left join (
					select a.dlng_no
						, count(*) as seat_cnt
						, sum(tkis_rc_amt) seat_amt
						, sum(case when b.TKIS_RTRCN_YN = 'Y' then 1 else 0 end) rtrcn_cnt
						, sum(case when b.TKIS_RTRCN_YN = 'Y' then b.TKIS_RTRCN_RC_AMT else 0 end) rtrcn_amt
						, sum(case when b.TKIS_RTRCN_YN = 'Y' then coalesce(b.tkis_rtrcn_fee,0) else 0 end) rtrcn_fee
					from T_INP_RAIL_TKISP1 b, T_INP_RAIL_TKISP1 b
					where a.tkis_no = b.tkis_no
					group by a.dlng_no) tk
					on (a.dlng_no = tk.dlng_no) tk
					left outer join proj_mbr c
					on (a.trco_mbr_telno = c.prj_mbr_tel)
					where a.stlm_dmnd_dt >= to_timestamp('202401020000'::text, 'yyyymmddhh24mi')
					and a.stlm_dmnd_dt >= tp_timestamp(:st_ymd::text, 'yyyymmdd')
					and a.stlm_dmnd_dt < to_timestamp(:et_ymd::text, 'yyyymmdd') + intreval '1' day
					and a.trnp_mean_cd = '13'
					and a.stlm_prcs_cd = '01'
					and a.trco_mng_no in ('OP003', 'OP015')
			) ta
			where chk = 'Y'
		) use_list union all
		select 2 pos, sum(seat_cnt) as seat_cnt, sum(seat_amt) as seat_amt, sum(rtrcn_cnt) as rtrcn_cnt, sum(rtrcn_amt) as rtrcn_amt
		from (
			select rung_end_tm, seat_cnt, seat_amt, rtrcn_cnt, seat_amt, rtrcn_cnt, rtrcn_amt, prj_mbr_nm, chk
			from (
				select a.stlm_rslt_trsm_dt as rung_end_tm, tk.seat_cnt, tk.seat_amt, tk.rtrcn_cnt, tk.rtrcn_amt
					, case when c.prj_mbr_tel is not null and seat_cnt = rtrcn_cnt and rtrcn_fee = 0 then 'N' else 'Y' end chk
					, prj_mbr_nm
				from kmaas.t_inp_dlngp1 a
				left join (
					select a.dlng_no, count(*) as seat_cnt, sum(stlm_amt) seat_amt, 
						sum(case when b.TKIS_RTRCN_YN = 'Y' then 1 else 0 end) rtrcn_cnt,
						sum(case when b.TKIS_RTRCN_YN = 'Y' then b.TKIS_RTRCN_AMT else 0 end) rtrcn_amt,
						sum(case when b.TKIS_RTRCN_YN = 'Y' then coalesce(b.tkis_rtrcn_fee,0) else 0 end) rtrcn_fee
					from t_inp_arex_tkism1 a, t_inp_arex_tkisp1 b
					where a.tkis_no = b.tkis_no
					group by a.dlng_no) tk
				on (a.dlng_no = tk.dlng_no)
				left outer join proj_mbr c
				on (a.trco_mbr_telno = c.prj_mbr_tel)
				inner join T_INP_DLNG_GROUPM1 d
				on (a.dlng_group_no = d.dlng_group_no)
				where a.stlm_dmnd_dt >= to_timestamp('202401020000'::text, 'yyyymmddhh24mi')
				and a.stlm_dmnd_dt >= to_timestamp(:st_ymd::text, 'yyyymmdd')
				and a.stlm_dmnd_dt < to_timestamp(:et_ymd::text, 'yyyymmdd') + interval '1' day
				and a.stlm_prcs_cd = '01'
				and a.trco_mng_no = 'OP012'
			) ta
			where chk = 'Y'
		) use_list union all
		select 6 pos, sum(seat_cnt) as seat_cnt, sum(seat_amt) as seat_amt, sum(rtrcn_cnt) rtrcn_cnt, sum(rtrcn_amt) rtrcn_amt
		from (
			select rung_end_tm, seat_cnt, seat_amt, rtrcn_cnt, rtrcn_amt
			from (
				select a.stlm_rslt_trsm_dt as rung_end_tm, seat_cnt, seat_amt, rtrcn_cmt, rtrcn_amt
				from (
					select a.stlm_rslt_trsm_dt as rung_end_tm, seat_cnt, seat_amt, rtrcn_cnt, rtrcn_amt,
						case when c.prj_mbr_tel is not null and seat_cnt = rtrcn_cnt and rtrcn_fee = 0 then 'N' else 'Y' end chk
					from kmaas.t_inp_dlngp1 a
					left join (select a.dlng_no, count(*) as seat_cnt, sum(TFARE) + max(tkis_fee) seat_amt
								, sum(case when b.TKIS_RTRCN_YN = 'Y' then 1 else 0 end) rtrcn_cnt
								, sum(case when b.TKIS_RTRCN_YN = 'Y' then coalesce(b.TFARE,0) - coalesce(b.TKIS_RTRCN_FEE,0) else 0 end) rtrcn_amt
								, sum(case when b.TKIS_RTRCN_YN = 'Y' then coalesce(b.tkis_rtrcn_fee,0) else 0 end) rtrcn_fee
								from T_INP_FLIT_TKISM1 a, T_INP_FLIT_TKISP1 b
								where a.tkis_no - b.tkis_no
								group by a.dlng_no) tk
					on (a.dlng_no = tk.dlng_no)
					left outer join proj_mbr c
					on (a.trco_mbr_telno = c.prj_mbr_tel)
					where a.stlm_dmnd_dt >= to_timestamp('202401020000'::text, 'yyyymmddhh24mi')
					and a.stlm_dmnd_dt >= to_timestamp(:st_ymd::text, 'yyyymmdd')
					and a.stlm_dmnd_dt < to_timestamp(:et_ymd::text, 'yyyymmdd') + interval '1' day
					and a.trnp_mean_cd = '11'
					and a.stlm_prcs_cd = '01') ta where chk = 'Y'
			) use_list union all
			select 7 pos, sum(seat_cnt) as seat_cnt, sum(amt) as amt, sum(rtrcn_cnt) rtrcn_cnt, sum(rtrcn_amt) rtrcn_amt
			from (
				select rung_end_tm, seat_cnt, amt, rtrcn_cnt, amt, rtrcn_cnt, amt, rtrcn_cnt, rtrcn_amt, prj_mbr_nm, chk
				from (
					select a.stlm_rslt_trsm_dt as rung_end_tm, seat_cnt, dlng_amt as amt, rtrcn_cnt, rtrcn_amt
						, case when c.prj_mbr_tel is not null and seat_cnt = rtrcn_cnt and rtrcn_fee = 0 then 'N' else 'Y' end chk
						, c.prj_mbr_nm
					from kmaas.t_inp_dlngp1 a
					left join (select a.dlng_no, count(*) as seat_cnt
								, sum(case when b.TKIS_RTRCN_YN = 'Y' then 1 else 0 end) rtrcn_cnt
								, sum(case when b.TKIS_RTRCn_YN = 'Y' then coalesce(b.frnd_amt,0) else 0 end) rtrcn_fee
								from t_inp_icbs_tkism1 a, t_inp_icbs_tkisp1 b
								where a.tkis_no = b.tkis_no group by a.dlng_no) tk
					on (a.dlng_no = tk.dlng_no)
					left outer join proj_mbr c
					on (a.trco_mbr_telno = c.prj_mbr_tel)
					where a.stlm_dmnd_dt >= to_timestamp(:st_ymd::text, 'yyyymmdd')
					and a.stlm_dmnd_dt < to_timestamp(:et_ymd::text, 'yyyymmdd') + interval '1' day
					and a.trnp_mean_cd = '16'
					and a.stlm_prcs_cd = '01'
			) ta where chk = 'Y'
	) use_list union all
	select 5 pos, count(*) cnt, sum(use_list.stlm_amt) stlm_amt, null as rtrcn_cnt, null as rtrcn_amt
	from (
		select case when jt.vehicleType = '18' then 'B' else 'K' end vehicle_nm, inp.stlm_amt
		from T_INP_DLNGP1 inp
		left join (select distinct rspns_psvn_dtl_dsctn::json ->> 'tripId' as RUNG_IDNO
					, rspns_psvn_dtl_dsctn::json -> 'vehicle' ->> 'vehicleTypeId' as vehicleType
					from T_DSD_PLCO_RSPNSD_APIL1 a
					where 1 = 1
					and rspns_cd in ('200', '201')
					and pvsn_api_no in ('PL103001', 'PL105001')
					and rspns_psvn_dtl_dsctn::json -> 'vehicle' ->> 'vehicleTypeID' is not null
					and rspns_pvsn_dt >= to_timestamp(:st_ymd::text, 'yyyymmdd')
					and rspns_pvsn_dt <= to_timestamp(:et_ymd::text, 'yyyymmdd') + interval '1' DAY
				) jt
		on (inp.pm_id = jt.RUNG_IDNO)
		where 1=1
		and inp.stlm_dmnd_dt >= to_timestamp(:st_ymd::text, 'yyyymmdd')
		and inp.stlm_dmnd_dt <= to_timestamp(:et_ymd::text, 'yyyymmdd') + interval '1' day
		and inp.trnp_mean_cd = '17'
		and inp.stlm_prcs_cd = '01'
	) use_list
	) a
) ta right outer join (
	select pos, case when pos = 1 then '코레일'
					 when pos = 2 then '공항철도'
					 when pos = 3 then '킥보드'
					 when pos = 4 then '자전거'
					 when pos = 5 then '소계'
					 when pos = 6 then '항공'
					 when pos = 7 then '시외버스'
					 when pos = 8 then '택시'
					 when pos = 9 then '합계'
				end m_name
	from (select generate_series(1,9) pos) a
) tb on (ta.pos = tb.pos) order bt tb.pos;