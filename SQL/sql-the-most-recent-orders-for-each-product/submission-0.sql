-- Write your query below
select product_name, product_id, order_id, order_date from (
select p.product_name, p.product_id, o.order_id, o.order_date, max(order_date) over(partition by p.product_name) as latest_product_date from orders o left join products p on o.product_id = p.product_id
) where order_date = latest_product_date order by product_name, product_id, order_id