Create database if not exists ammardb;

use ammardb;

create table student(
rollno int,
Name varchar(40),
Class varchar(40),
primary key (rollno));

drop table student;

insert into student (rollno,Name,Class)
values
(1,"Ammar","BS CS 2nd"),
(2,"Mubashir","BS CS 2nd"),
(3,"Alyan","BS CS 2nd");

select * from student;




