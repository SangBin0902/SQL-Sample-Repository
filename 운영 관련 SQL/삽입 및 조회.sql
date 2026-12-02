-- 2026년 2월 날짜 시리즈와 직원 인덱스 생성 후 스케줄 삽입

with EmployeeIndex as (
	select id, ROW_NUMBER() over (order by id) - 1 as emp_idx from employees
),
DateSeries as (
	-- 2월 1일부터 28일까지 28일간 날짜 생성
	select date '2026-02-01' + i * interval '1 day' as work_date
	from generate_series(0, 27) as i
)
insert into schedules (work_date, employee_id, shift_id, status)
select
	ds.work_date,
	ei.id,
	case
		-- (work_date - 기준일) 일수와 직원 인덱스 합을 4로 나눈 나머지 0이면 휴무 (NULL shift)
		when (((extract(day from (ds.work_date - date '2026-02-01'))::INT + ei.emp_idx) % 4) = 0) then null
		else (((extract(day from (ds.work_date - date '2026-02-01'))::INT + ei.emp_idx) % 3) + 1)
	end as shift_id,
	case
		when (((extract(day from (ds.work_date - date '2026-02-01'))::INT + ei.emp_idx) % 4) = 0) then '휴무'
		else '근무'
	end as status
from DateSeries ds
cross join EmployeeIndex ei
order by ds.work_date, ei.emp_idx;


-- 3월 기존 스케줄 삭제 쿼리
delete from schedules where work_date between date '2026-03-01' and date '2026-03-31';


-- 스케줄표 조회
select
	s.work_date as 날짜,
	e.name as 이름,
	case s.shift_id 
		when 1 then '오전'
		when 2 then '오후'
		when 3 then '야간'
		else '휴무'
	end as 근무시간대,
	s.status as 근무상태
from schedules s 
left join employees e on s.employee_id = e.id 
order by e.name asc, s.work_date asc;

	
-- 각 인원들의 한달 근무 횟수
select
	e.name as employee_name,
	count(case when s.shift_id = 1 then 1 end) as 오전근무횟수,
	count(case when s.shift_id = 2 then 1 end) as 오후근무횟수,
	count(case when s.shift_id = 3 then 1 end) as 야간근무횟수,
	count(case when s.status = '휴무' then 1 end) as 휴무횟수
from schedules s
join employees e on s.employee_id = e.id
where s.work_date between date '2026-03-01' and date '2026-03-31'
group by e.name
order by e.name asc;

