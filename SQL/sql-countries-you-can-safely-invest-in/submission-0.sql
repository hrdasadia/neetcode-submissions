with calc as (
select c1.name as caller_country, c2.name as callee_country, c.duration from calls c left join person p1 on c.caller_id = p1.id left join person p2 on c.callee_id = p2.id left join country c1 on substr(p1.phone_number, 0,4) = c1.country_code left join country c2 on substr(p2.phone_number,0,4) = c2.country_code
), global_avg as (
    select avg(duration) from calls
), semi_res as (
    select caller_country as country, duration from calc union all select callee_country as country, duration from calc
), full_res as( select country, avg(duration) as avg_dur from semi_res group by country)
select country from full_res cross join global_avg where avg_dur > avg