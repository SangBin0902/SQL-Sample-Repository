---데이터 가져오기


=-- navermap 수정 

-- naver는 한번에 모든 데이터 fetch가 안되므로 찾기> 정보 제공처 찾기
--(array['조윤호','백제우','김현지','김상빈'])[?] : 물음표에 자신의 index 넣을것 : 1번 조윤호 ...

let map = new Map();

document.querySelectorAll('.route_area li').forEach((el, idx) => {

  let route_id = el.getElementsByClassName('route_id')[0].innerText;
  let route_name = el.getElementsByClassName('route_name')[0].innerText;
  let trim_route_name = route_name.match(/[^/\n].+/g);

  map.set(parseInt(idx) + 1,
    'select ' + (parseInt(idx) + 1) + " sn, '" + route_id + "' ars_id, '" +
    trim_route_name[trim_route_name.length - 1] + "' station_nm union all"
  );
});

console.log('with nk_bus as (');
console.table(Array.from(map));
console.log(')');
console.log("insert into nk_gg_businfo select 'N' CPN, '###route_id###' route_id, sn::int sn, ars_id, station_nm, (array['조윤호','백재우','김현지','김상빈'])[4] worker, '31240' city_code from nk_bus");

---kakaomap 수정

let map = new Map();

document.querySelectorAll('.stops li').forEach((el, idx) => {

  let busid = el.getElementsByClassName('busid')[0].textContent;
  let busstop = el.getElementsByClassName('busstop')[0].textContent;

  map.set(parseInt(idx) + 1,
    'select ' + (parseInt(idx) + 1) + " sn, '" + busid + "' ars_id, '" +
    busstop + "' station_nm union all"
  );
});

console.log('with nk_bus as (');
console.table(Array.from(map));
console.log(')');
console.log("insert into nk_gg_businfo select 'K' CPN, '###route_id###' route_id, sn::int sn, ars_id, station_nm, (array['조윤호','백재우','김현지','김상빈'])[4] worker, '31240' city_code from nk_bus");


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
where r_id = 'GGB204000026'
-- and ars_id_cmp||station_nm_cmp||sn_cmp||cnt_cmp != 'OOOO'
order by r_id,sn::int;

-- schema 비우기 

truncate table nk_stn_ky;


