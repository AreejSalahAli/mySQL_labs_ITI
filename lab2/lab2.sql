alter table student add birth_date DATE;

alter table student add first_name VARCHAR(50), add last_name VARCHAR(50);

update student set first_name=SUBSTRING_INDEX(student_name, ' ', 1), last_name=SUBSTRING_INDEX(student_name, ' ', -1);

alter table student modify first_name VARCHAR(50) NOT NULL, modify last_name VARCHAR(50) NOT NULL;

alter table student drop column student_name;

update student set birth_date='2003-01-08' where first_name='Ahmed' AND last_name='Mohamed';



select * from student;

select * from student where gender='Male';

select COUNT(*) from student where gender='Female';

select * from student where gender='Male' AND birth_date<'1991-10-01';

select course_name,max_score from course order by max_score;

select course_name,max_score from course order by max_score desc limit 1;

select * from student where first_name LIKE 'A%';

select COUNT(*) from student where first_name='Mohammed';

select gender, count(*) from student group by gender;

select first_name,count(first_name) from student group by first_name having count(first_name)>2;



create view student_track_view as select s.first_name,s.last_name,t.track_name from student s join track t on s.track_id=t.track_id;

create view track_course_view as select t.track_name,c.course_name from
track t join track_course tc on t.track_id=tc.track_id join course c on tc.course_id=c.course_id;

create view student_course_view as select s.first_name,s.last_name, c.course_name from student s join track_course tc on s.track_id=tc.track_id join course c on tc.course_id=c.course_id;

create view student_course_exam_view as select s.first_name,s.last_name,
 c.course_name,e.score from student s join track_course tc on s.track_id=tc.track_id join course c on tc.course_id=c.course_id join exam e on s.student_id=e.student_id and c.course_id=e.course_id;



delete from student where student_id in (select student_id from exam where score<50 and course_id=1);
