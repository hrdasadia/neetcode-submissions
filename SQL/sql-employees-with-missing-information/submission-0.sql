-- Write your query below
select * from (
select employee_id from employees where employee_id not in (select employee_id from salaries)
union all
select employee_id from salaries where employee_id not in (select employee_id from employees)
) order by employee_id