-- Write your query below
select department_name as department, employee_name as employee, salary from(
select e.name as employee_name, e.salary, max(salary) over(partition by d.name order by salary desc) as max_dept_sal, d.name as department_name from employee e join department d on e.department_id=d.id
) where salary = max_dept_sal