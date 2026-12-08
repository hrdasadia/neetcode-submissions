-- Write your query below
select t2.name, sum(t1.amount) as balance from transactions t1 inner join users t2 on t1.account = t2.account group by t2.name having sum(t1.amount) > 10000  