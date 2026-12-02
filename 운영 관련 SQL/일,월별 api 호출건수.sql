-- 일,월별 api 호출건수

select
	coalesce(ymd, '합계') ymd,
	coalesce(sum(cnt), 0) "계",
	coalesce(sum(case when cd_ref = '17' then cnt end), 0) "PM",
	coalesce(sum(case when cd_ref = '11' then cnt end), 0) "항공",
	coalesce(sum(case when cd_ref = '13' then cnt end), 0) "열차",
	coalesce(sum(case when cd_ref = '14' then cnt end), 0) "도시철도",
	coalesce(sum(case when cd_ref = '1602' then cnt end), 0) "고속버스",
	coalesce(sum(case when cd_ref = '1601' then cnt end), 0) "시외버스",
	coalesce(sum(case when cd_ref = '15' then cnt end), 0) "시내버스",
	coalesce(sum(case when cd_ref = '19' then cnt end), 0) "택시",
	coalesce(sum(case when cd_ref = '20' then cnt end), 0) "DRT",
	coalesce(sum(cnt) - sum(case when cd_ref in ('17','11','13','1602','1601','20','15','14','18','19') then cnt end),0) "기타"
from (
	select
		pvsn_api_no,
		to_char(a.dmnd_rcpt_dt, 'yyyy-mm-dd') || ' (' || (array['일','월','화','수','목','금','토'])[extract(DOW from a.dmnd_rcpt_dt)+1] || '요일)' ymd,
		count(*) cnt
	from t_dsd_plco_dmnd_apil1 a
	where a.dmnd_rcpt_dt >= to_timestamp(:st_ymd::text, 'yyyymmdd')
	  and a.dmnd_rcpt_dt < to_timestamp(:et_ymd::text, 'yyyymmdd') + interval '1' day
	  and a.pvsn_api_no != ''
	group by pvsn_api_no, to_char(a.dmnd_rcpt_dt, 'yyyy-mm-dd') || ' (' || (array['일','월','화','수','목','금','토'])[extract(DOW from a.dmnd_rcpt_dt)+1] || '요일)') ta
	left outer join (
		select
			a.cd_ref,
			a.trnp_mean_cd,
			b.trnp_mean_nm,
			c.api_no
		from (
			select
				trnp_mean_cd,
				case when substr(trnp_mean_cd, 1, 4) in ('1601', '1602') then trnp_mean_cd
					 when substr(trnp_mean_cd, 1, 2) in ('00','11','12','13','14','15','17','18','19','20','31','32','33','41')
					 then substr(trnp_mean_cd, 1, 2) end cd_ref
			from t_dsd_trnp_meanc1) a
			inner join t_dsd_trnp_meanc1 b
			on (a.cd_ref = b.trnp_mean_cd)
			inner join t_api_apim1 c
			on (a.trnp_mean_cd = c.trnp_mean_cd)
			where a.cd_ref is not null) tb
	on (ta.pvsn_api_no = tb.api_no)
	group by rollup(ymd) order by 1;
	
	