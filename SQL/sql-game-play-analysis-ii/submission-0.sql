-- Write your query below
with cte as(select player_id, min(event_date) as first_login from activity group by player_id
)
select a.player_id, a.device_id from activity a inner join cte c on a.player_id = c.player_id and a.event_date = c.first_login
