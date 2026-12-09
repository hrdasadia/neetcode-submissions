-- Write your query below
with ts as(
select team_id, count(team_id) as team_size from employee group by team_id
) select employee_id, team_size from employee left join ts on employee.team_id=ts.team_id