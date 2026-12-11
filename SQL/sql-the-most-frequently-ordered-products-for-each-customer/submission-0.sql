-- Write your query below
select customer_id, product_id, product_name from (
select customer_id, product_id, product_name, max_cnt, max(max_cnt) over(partition by customer_id) as fav from(
select customer_id, product_id, product_name, count(product_id) as max_cnt from (
select o.order_id, o.order_date, c.customer_id, c.name as customer_name, p.product_id, p.product_name, p.price from orders o join customers c on o.customer_id = c.customer_id join products p on o.product_id = p.product_id
) group by customer_id, product_id, product_name)) where max_cnt = fav