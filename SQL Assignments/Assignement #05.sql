Create database course;

use course;

-- Teacher Table --

Create table teacher(
tid int primary key,
t_name varchar(30),
department varchar(25),
specilaization varchar(25)
);

-- Inserting Data into Teacher Table --

insert into teacher
(tid,t_name,department,specilaization)
values
(1,"Sir Amil","CS","Database & AI"),
(2,"Sir Tayyab","IT","Java & C++"),
(3,"Mam Sheeba","CS","A.I & Data Security"),
(4,"Sir Qammar","IT","Networking"),
(5,"Sir Dr.Asif Kabir","CS","Networking");

select * from teacher;

-- Course Table --

create table course(
Courseid int primary key,
coursename varchar(25),
credithours int,
marks int,
tid int,
foreign key (tid) references teacher(tid)
); 

-- Inserting Data into course Table --

insert into course 
(Courseid,coursename,credithours,marks,tid)
values
(10,"Database Systems",4,200,1),
(11,"OOP",4,200,3),
(12,"Web Development",4,200,1),
(13,"E-Comerece",4,200,3),
(14,"Mobile App Development",3,150,2),
(15,"Operating System",4,200,4),
(16,"Discrete Structure",3,150,4),
(17,"Programming Fundamentals",4,200,1),
(18,"DSA",4,200,3),
(19,"Data Mining",4,200,2),
(20,"Digital Image Processing",4,200,2),
(21,"Networking",4,200,4),
(22,"Cloud Computing",4,200,5),
(23,"Software Engineering",4,200,5),
(24,"Artificial Intelligence",4,200,5);

select * from course;
