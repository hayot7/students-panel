
create database students;

\c students;


create table students (
    student_id serial primary key,
    name varchar(50),
    city varchar(50),
    score int,
    birth_date date
);

create table courses (
    course_id serial primary key,
    course_name varchar(50),
    student_id int references students(student_id),
    score int
);

create table teachers (
    teacher_id serial primary key,
    name varchar(50),
    city varchar(50),
    experience int
);


insert into students (name, city, score, birth_date) values
    ('ali', 'tashkent', 90, '2004-03-12'),
    ('iroda', 'samarkand', 76, '2002-07-21'),
    ('sardor', 'tashkent', 83, '2003-01-10'),
    ('madina', 'bukhara', 92, '2001-11-05'),
    ('jamshid', 'khorezm', 68, '2005-05-30');


insert into teachers (name, city, experience) values
    ('rustam', 'tashkent', 10),
    ('gulnoza', 'samarkand', 7),
    ('sirojiddin', 'khorezm', 12),
    ('malika', 'bukhara', 5);


create index idx_students_id on students(student_id);
create index idx_teachers_id on teachers(teacher_id);


select * from students order by score desc;
select * from students order by score asc;


select * from students
order by student_id
offset 5 limit 10;

select city, count(*) as student_count
from students
group by city;


select name, birth_date as date_of_birth
from students;


select name, city, 'student' as person_type
from students
union
select name, city, 'teacher' as person_type
from teachers;


select course_name, avg(score) as average_score
from courses
group by course_name
having avg(score) > 80;


select * from students where (score between 70 and 90) or city = 'tashkent';


select * from students where name ilike 'sh%' or name ilike '%sh';

select * from teachers where name ilike 'r%';
