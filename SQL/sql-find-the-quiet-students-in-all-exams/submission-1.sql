with not_quiet as (
  select distinct student_id
  from exam e
  where score = (select min(score) from exam where exam_id = e.exam_id)
     or score = (select max(score) from exam where exam_id = e.exam_id)
)
select distinct s.student_id, s.student_name
from student s
join exam e on s.student_id = e.student_id
where s.student_id not in (select student_id from not_quiet)
order by s.student_id;