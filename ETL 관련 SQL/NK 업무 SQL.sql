
-- 업무 sql(노선 조회)   
select 
   r_id route_id 
  ,topis_rid
  ,n_rid
  ,k_rid
  ,ars_id_cmp
  ,station_nm_cmp
  ,sn_cmp
  ,cnt_cmp
  ,topis_sn
  ,n_sn
  ,k_sn
  ,topis_ars_id
  ,n_ars_id
  ,k_ars_id
  ,topis_station_nm 
  ,n_station_nm      
  ,k_station_nm     
  ,topis_cnt
  ,n_cnt
  ,k_cnt 
from (
  select coalesce(a.route_id,b.route_id,c.route_id) r_id
        ,coalesce(a.seq,b.sn,c.sn) sn 
        ,case when a.ars_id = b.ars_id and a.ars_id = c.ars_id then 'O' 
          else 'X' end ars_id_cmp
        ,case when a.station_nm = b.station_nm and a.station_nm = c.station_nm then 'O' 
          else 'X' end  station_nm_cmp
        ,case when a.seq::int = b.sn::int and  a.seq::int = c.sn::int  then 'O' 
          else 'X' end sn_cmp
        ,case when  COUNT(a.seq) over( partition by a.route_id ) = COUNT(b.sn) over(partition by b.route_id,b.cpn) 
           and COUNT(a.seq) over(partition by a.route_id) = COUNT(c.sn) over(partition by c.route_id,c.cpn)  then 'O' 
         else 'X' end cnt_cmp   
        ,a.route_id  topis_rid
		,b.route_id  n_rid
		,c.route_id	 k_rid	 
        ,a.seq          topis_sn
        ,b.sn           n_sn    
        ,c.sn           k_sn    
        ,a.ars_id       topis_ars_id
        ,b.ars_id       n_ars_id     
        ,c.ars_id       k_ars_id
        ,a.station_nm   topis_station_nm
        ,b.station_nm   n_station_nm 
        ,c.station_nm   k_station_nm
        ,COUNT(a.seq) over( partition by a.route_id ) topis_cnt
        ,COUNT(b.sn) over( partition by b.route_id,b.cpn ) n_cnt
        ,COUNT(c.sn) over( partition by c.route_id,c.cpn ) k_cnt
  from topis_stn a full outer join (select * from nk_gg_businfo where cpn ='N')b 
  on (a.seq::int = b.sn::int 
     and a.route_id = b.route_id )
  full outer join (select * from nk_gg_businfo where cpn ='K') c
  on (   a.seq::int = c.sn::int  
     and c.sn::int  = b.sn::int
     and a.route_id = c.route_id 
     and c.route_id = b.route_id)  
)
where r_id = '241355001'
-- and ars_id_cmp||station_nm_cmp||sn_cmp||cnt_cmp != 'OOOO'
order by r_id,sn::int;

-- 입력한 데이터 개수 카운트(네이버 기준)
select count(*) from nk_gg_businfo 
where sn = '1' and city_code = '31240' and cpn = 'N';

