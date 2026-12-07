-- Write your query below
with match_points as (
select match_id, host_team,
case when host_goals > guest_goals then 3
     when guest_goals > host_goals then 0
     when guest_goals = host_goals then 1
end as host_points,
guest_team,
case when guest_goals > host_goals then 3
     when host_goals > guest_goals then 0
     when guest_goals = host_goals then 1
end as guest_points
from matches
),
hosts as ( 
select team_id, team_name, sum(host_points) as num_points from teams left join match_points on teams.team_id = match_points.host_team group by team_id, team_name
), 
guests as ( 
select team_id, team_name, sum(guest_points) as num_points from teams left join match_points on teams.team_id = match_points.guest_team group by team_id, team_name
)
select a.team_id team_id, a.team_name team_name, coalesce(a.num_points, 0) + coalesce(b.num_points, 0) as num_points from hosts a inner join guests b on a.team_id = b.team_id order by num_points desc, team_id
