-- Write your query below
select transaction_id from (
select transaction_id, day, amount, max(amount) over(partition by date(day)) as max_amt from transactions
) where amount = max_amt order by transaction_id