-- Write your query below
select project_id, employee_id from (
select p.project_id, e.employee_id, e.experience_years, max(e.experience_years) over(partition by p.project_id) as max_exp from project p join employee e on p.employee_id=e.employee_id
) where experience_years = max_exp