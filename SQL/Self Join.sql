create database company;

use company;

create table employee(
id int,
Name varchar(50),
manager_id int 
);


insert into employee(id,Name,manager_id)
values (101,"Ammar",null),
(102,"Ali",101),
(103,"Usman",104),
(104,"Jawad",101),
(105,"Ahmed",104);

select * from employee;

select a.name as Manager,B.name as Name from employee as a
join employee as b
where a.id=b.manager_id;