-- Write your query below
select distinct page_id as recommended_page from likes where user_id in ( 
select user2_id as usera from friendship where user1_id = 1
union all
select user1_id as usera from friendship where user2_id = 1
) except (select distinct page_id as recommended_page from likes where user_id = 1)