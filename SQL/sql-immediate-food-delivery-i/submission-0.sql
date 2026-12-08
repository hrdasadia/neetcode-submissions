-- Write your query below
with vals as(
select
case
when order_date = customer_pref_delivery_date then 'same'
else 'other'
end as category
from delivery
)
select round(100.0 * (select count(1) from vals where category = 'same') / (select count(1) from vals), 2) as immediate_percentage