-- Write your query below
select node as id, case when parent is null then 'Root' when parent is not null and child is not null then 'Inner' when child is null then 'Leaf' end as type from ( 
select node, min(parent) as parent, min(child) as child from (
select t1.id as node, t1.p_id as parent, t2.id as child from tree t1 left join tree t2 on t1.id = t2.p_id
) group by node)order by node
