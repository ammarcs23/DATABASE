create database paper;

use paper;


create table student(
id int primary key,
name varchar(50),
age int,
marks int
);

insert into student (id,name,age,marks)
values
(1,"Ammar",20,100),
(2,"Muqaddas",21,95),
(3,"Ali",20,80),
(4,"Sana",20,96),
(5,"Urooj",24,100);

truncate table student;

select * from student;

update student
set 
marks=96 where id=4; 

alter table student 
add column gender varchar(50); 



delete from student where id=3;