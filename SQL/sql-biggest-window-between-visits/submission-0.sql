-- Write your query below
select user_id, max(win) as biggest_window from (
select user_id, next_date - visit_date as win from (
select user_id, visit_date, lead(visit_date) over(partition by user_id order by visit_date) as next_date from (
select distinct user_id, date('2021-1-1') as visit_date from user_visits
union all
select user_id, visit_date from user_visits
)) where next_date is not null) group by user_id order by user_id