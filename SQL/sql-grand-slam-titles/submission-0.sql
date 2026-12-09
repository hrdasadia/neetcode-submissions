-- Write your query below
select player_id, player_name, count(1) as grand_slams_count from (
select p.player_id, p.player_name from players p left join championships c on p.player_id = c.wimbledon where c.wimbledon is not null
union all
select p.player_id, p.player_name from players p left join championships c on p.player_id = c.fr_open where c.fr_open is not null
union all
select p.player_id, p.player_name from players p left join championships c on p.player_id = c.us_open where c.us_open is not null
union all
select p.player_id, p.player_name from players p left join championships c on p.player_id = c.au_open where c.au_open is not null
) group by player_id, player_name