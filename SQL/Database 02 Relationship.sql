create database college;

use college;

create table students(
Id int primary key,
Name varchar(50),
marks int,
grade varchar(50),
city varchar(50)
);

insert into students (Id,Name,marks,grade,city)
values (1,"Ammar",750,"A","Kotli"),
(2,"Ali",720,"A","Kotli"),
(3,"Ahmed",700,"A","Nakyal"),
(4,"Usman",705,"A","Nakyal"),
(5,"Jawad",700,"A","Sehnsa");

select * from students;

drop database world;