Create database sub;

use sub;

Create table students(
id int,
Name varchar(50),
marks int,
grade varchar(5)
);

insert into students (id,Name,marks,grade)
values (1,"Ammar",90,"A+"),
(2,"Ali",85,"A+"),
(3,"Ahmed",80,"A"),
(4,"Usman",75,"B+"),
(5,"Jawad",70,"B");

select avg(marks) from students;


select Name,Marks from students
where marks>=((select avg(marks) from students));


