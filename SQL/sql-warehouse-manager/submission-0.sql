-- Write your query below
with tt as (
select name, warehouse.product_id, units* width* length* height as volume from warehouse left join products on warehouse.product_id = products.product_id
) select name as warehouse_name, sum(volume) as volume from tt group by name