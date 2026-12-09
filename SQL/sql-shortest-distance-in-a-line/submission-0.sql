-- Write your query below
select min(dist) as shortest from(
select a, b, abs(a-b) as dist from (
select a1.x a, a2.x b from point a1 cross join point a2
) where a <> b
)