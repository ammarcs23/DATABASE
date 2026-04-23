create database joins;

use joins;

create table student(
id int primary key,
Name Varchar(50),
Class varchar(50)
);

create table courses(
course_id int primary key,
course_title varchar(50)
);

insert into student(id,Name,Class)
values (1,"Ammar","9th"),
(2,"Ahmed","9th"),
(3,"Usman","9th"),
(4,"Jawad","9th"),
(5,"Subhan","9th");

insert into courses (course_id,course_title)
values(1,"English"),
(2,"Science"),
(6,"Computer Science"),
(7,"Chemistry"),
(8,"Physics");


select * from student
inner join courses on
student.id=courses.course_id