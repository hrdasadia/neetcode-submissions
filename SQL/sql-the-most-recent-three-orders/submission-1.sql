-- Write your query below
select customer_name, customer_id, order_id, order_date from (
select c.name as customer_name, c.customer_id, o.order_id, o.order_date, dense_rank() over(partition by c.name order by o.order_date desc) as latest_orders from orders o join customers c on o.customer_id = c.customer_id
) where latest_orders <= 3 order by customer_name, customer_id, order_date desc