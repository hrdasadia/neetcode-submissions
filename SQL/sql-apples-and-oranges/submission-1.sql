-- Write your query below
with cte1 as (
select sale_date, fruit, sum(sold_num) as total_sold from sales group by sale_date, fruit
), cte2 as (
    select c1.sale_date, case when c1.fruit = 'apples' then c1.total_sold else null end as apples_sold, case when c2.fruit = 'oranges' then c2.total_sold else null end as orange_sold from cte1 c1 join cte1 c2 on c1.sale_date = c2.sale_date and c1.fruit <> c2.fruit)
select sale_date, apples_sold-orange_sold as diff from cte2 where apples_sold is not null and orange_sold is not null