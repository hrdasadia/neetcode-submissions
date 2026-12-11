-- Write your query below
with first_order as(
select distinct employee_id from employees where manager_id = 1 and employee_id <> 1
), second_order as(
    select distinct employee_id from employees where manager_id in (select employee_id from first_order))
, third_order as(
    select distinct employee_id from employees where manager_id in (select employee_id from second_order))
select employee_id from first_order 
union all 
select employee_id from second_order 
union all 
select employee_id from third_order