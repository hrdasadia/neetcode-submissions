-- Write your query below
with cte as (
    select student_id, max(score) as max_score from exam_results group by student_id
)
select cte.student_id, min(exam_results.exam_id) as exam_id, cte.max_score as score from cte left join exam_results on cte.max_score = exam_results.score and cte.student_id = exam_results.student_id group by cte.student_id, cte.max_score order by student_id
