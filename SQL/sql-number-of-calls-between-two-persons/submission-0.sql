-- Write your query below
select person1, person2, sum(call_count) as call_count, sum(total_duration) as total_duration from(
select from_id as person1, to_id as person2, count(1) as call_count, sum(duration) as total_duration from calls 
where from_id < to_id
group by from_id, to_id 
union all
select to_id as person1, from_id as person2, count(1) as call_count, sum(duration) as total_duration from calls 
where from_id > to_id
group by from_id, to_id 
) group by person1, person2