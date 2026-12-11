SELECT min(log_id) AS start_id, max(log_id) AS end_id
FROM (
    SELECT log_id, log_id - row_number() OVER (ORDER BY log_id) AS grp
    FROM logs
)
GROUP BY grp
ORDER BY start_id