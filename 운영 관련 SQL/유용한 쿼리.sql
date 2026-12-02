-- db 테이블명, 컬럼명 찾아내는 쿼리

select table_name, column_name
from information_schema.columns
where lower(table_name) in ('t_inp_icbs_tkism1', 't_inp_icbs_tkisp1')
and (lower(column_name) like '%amt%'
or (lower(column_name) like '%fee%'
or (lower(column_name) like '%rtrcn%'
or (lower(column_name) like '%frnd%')
order by table_name, column_name;