-- 주말 2로테이션으로 변경한 쿼리

with EmployeeIndex as (
	select
		id,
		row_number() over (order by id) - 1 as emp_idx
	from employees
),
DateSeries as (
	select
		date '2026-03-01' + i * interval '1 day' as work_date,
		i as day_num
	from generate_series(0, 30) as i
),
ShiftCalc as (
	select
		ds.work_date,
		ds.day_num,
		ei.id,
		ei.emp_idx,
		ds.day_num + ei.emp_idx as combined_idx,
		extract(dow from ds.work_date) as dow
	from DateSeries ds
	cross join EmployeeIndex ei
)
insert into schedules (work_date, employee_id, shift_id, status, day_type)
select
	work_date,
	id,
	case 
		when dow in (0,6) then
			case
				when (combined_idx % 4) in (0,1) then null
				else (combined_idx % 2) + 1
			end
		else
			case
				when (combined_idx % 4) = 0 then null
				else (combined_idx % 3) + 1
			end
	end as shift_id,
	case 
		when dow in (0,6) then
			case 
				when (combined_idx % 4) in (0,1) then '휴무'
				else '근무'
			end
		else
			case
				when (combined_idx % 4) = 0 then '휴무'
				else '근무'
			end
	end as status,
	case 
		when dow in (0,6) then '주말'
		else '평일'
	end as day_type
from ShiftCalc
order by work_date, emp_idx;

-- 스케줄 조회 쿼리
-- 해당 날짜 스케줄만 조회

select
	s.work_date as 날짜,
	e.name as 이름,
	case s.shift_id
		when 1 then '오전'
		when 2 then '오후'
		when 3 then '야간'
		else '휴무'
	end as 근무시간대,
	s.status as 근무상태,
	case 
		when extract(dow from s.work_date) in (0, 6) then '주말'
		else '평일'
	end as 평일_주말_구분
from schedules s
left join employees e on s.employee_id = e.id
where s.work_date = :target_date
order by e.name;


-- 인원별 근무 횟수 조회

select
	e.id as employee_id,
	e.name as 이름, 
	count(case when s.status = '근무' and extract(dow from s.work_date) not in (0,6) then 1 end) as 평일_근무_횟수,
	count(case when s.status = '근무' and extract(dow from s.work_date) in (0,6) then 1 end) as 주말_근무_횟수
from employees e
left join schedules s on e.id = s.employee_id
group by e.id, e.name
order by e.id;


-- 인덱스, 날짜 차이 계산 결과 확인

with EmployeeIndex as (
	select id, ROW_NUMBER() over (order by id) - 1 as emp_idx from employees
),
DateSeries as (
	select date '2026-02-01' + i * interval ' 1day' as work_date
	from generate_series(0, 27) as i
)
select 
	ds.work_date,
	ei.id as employee_id,
	ei.emp_idx,
	(extract(day from (ds.work_date - date '2026-02-01'))::INT) as date_idx, -- 대상 날짜가 기준 날짜인 '2026-02-01'부터 며칠 차이 나는지 숫자로 표현
	((extract(day from (ds.work_date - date '2026-02-01'))::INT + ei.emp_idx)) as combined_idx -- date_idx에 직원별 인덱스(emp_idx, 0부터 시작하는 직원 순번)를 더한  값
from DateSeries ds
cross join employeeIndex ei
where ds.work_date = date '2026-02-07'
order by ei.emp_idx;

-- 인원별 월별 근무 시간 총합 조회

select
	e.name as 이름,
	sum(
	 case s.shift_id
	 when 1 then 8
	 when 2 then 8
	 when 3 then 8
	 else 0
	end
	) as 총근무시간
from schedules s
join employees e on s.employee_id = e.id 
where s.work_date between date '2026-02-01' and date '2026-02-28'
and s.status = '근무'
group by e.name
order by e.name;

-- 특정 직원의 특정 기간 근무 기록 상세 조회

select 
	s.work_date as 날짜,
	case s.shift_id
		when 1 then '오전'
		when 2 then '오후'
		when 3 then '야간'
		else '휴무'
	end as 근무시간대,
	s.status as 근무상태
from schedules s 
where s.employee_id = :employee_id
and s.work_date between :start_date and :end_date
order by s.work_date;

-- 월별/분기별 근무 동향 요약

select
	date_trunc('month', s.work_date) as 근무_월,
	count(*) filter (where s.status = '근무') as 총_근무_횟수,
	count(*) filter (where s.status = '휴무') as 총_휴무_횟수,
	avg(count(*) filter (where s.status= '근무')) over () as 평균_근무_횟수
from schedules s
group by 근무_월
order by 근무_월 desc;





