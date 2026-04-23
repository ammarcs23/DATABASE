Create database employee;

use employee;

Create table dept(
deptno int Primary key,
dname varchar(50),
Loc varchar(30)
);
drop table dept;
insert into dept 
(deptno,dname,loc)
values
(10,"Accounting","New York"),
(20,"Research","Dallas"),
(30,"Sales","Chicago"),
(40,"Operations","Boston");

-- Select Queries --

select * from dept where loc="New York";

select * from dept;

create table emp(
empno int primary key,
Ename varchar(50),
job varchar(30),
MGR int,
hiredate date,
sal int,
comm int,
deptno int,
foreign key (deptno) references dept(deptno)
on update cascade
on delete cascade
);

drop table emp;
insert into emp
(empno,Ename,job,MGR,hiredate,sal,comm,deptno)
values
(7369,"Smith","Clerk",7902,'1980-12-17',800,0,20),
(7499,"Allen","Salesman",7698,'1981-02-20',1600,300,30),
(7521,"Ward","Salesman",7698,'1981-02-22',1250,500,30),
(7566,"Jones","Manager",7839,'1981-04-02',2975,0,20),
(7654,"Martin","Salesman",7698,'1981-09-28',1250,1400,30),
(7698,"Blake","Manager",7839,'1981-05-01',2850,0,30),
(7782,"Clark","Manager",7839,'1981-06-09',2450,0,10),
(7788,"Scott","Analyst",7566,'1987-04-19',3000,0,20),
(7839,"King","President",0,'1981-11-17',5000,0,10),
(7844,"Truner","Salesman",7698,'1981-09-08',1500,0,30),
(7876,"Adams","Clerk",7788,'1987-05-23',1100,0,20),
(7900,"James","Clerk",7698,'1981-12-03',950,0,30),
(7902,"Ford","Analyst",7566,'1981-12-03',3000,0,20),
(7934,"Miller","Clerk",7782,'1982-01-23',1300,0,10);

-- Select Queries --

select * from emp;

select Ename,job,Mgr from emp;

select * from emp where job="Clerk";

select distinct deptno from emp;

select distinct job from emp;

select distinct deptno,job from emp;

select Ename from emp where Ename like "S%";

select Ename from emp where Ename like "____";

select Ename from emp where Ename like "__A%";

select count(*) from emp where deptno=10;

select count(comm) from emp;

select avg(sal) from emp;

select * from emp where sal>1000;

select avg(sal),max(sal),min(sal) from emp;

select * from emp where job in("Clerk","Manager");

select * from emp where sal between 800 and 1100;

select sal*12+300 from emp;

select (sal+300)*12 from emp;

select * from emp where sal>=800;

select * from emp order by job desc;

select Ename,sal from emp order by deptno,sal desc;



-- Truncate Queries --

truncate table salary;

-- Dropping Table --

drop table salary;


-- Alter Queries --

alter table dept rename to Department;

Alter table emp change comm commisiom int;

alter table emp rename column commisiom to comission;

alter table emp modify MGR varchar(60);

alter table emp drop column comission;

alter table emp add column comission int;

-- 2nd Way to rename a table --

rename table department to dept;

-- Update Query --
update dept 
set dname="Accounting" where deptno=10;

-- Delete Query --
delete from dept where deptno=10;

-- joins --
-- Left Join --

select A.Ename,A.sal,B.loc,B.dname from emp as A
left Join dept as B
on A.deptno=B.deptno;

-- Right Join --
select A.Ename,A.sal,B.loc,B.dname from emp as A
right join dept as B
on A.deptno=B.deptno;

-- Inner Join --
select A.Ename,A.sal,B.loc,B.dname from emp as A
Inner join dept as B
on A.deptno=B.deptno;

-- Left Exculsive Join --

select A.Ename,A.sal,B.loc,B.dname from emp as A
left join dept as B
on A.deptno=B.deptno
where B.deptno is null;

-- Right Exculsive Join --

select A.Ename,A.sal,B.loc,B.dname from emp as A
Right join dept as B
on A.deptno=B.deptno
where A.deptno is null;

-- Self Join --

select A.Ename,A.sal from emp as A
join emp as b
on A.deptno=b.deptno;

-- Full Join --
select * from emp as A
Left join dept as B	
on A.deptno=B.deptno
union
select * from emp as A
right join dept as B
on A.deptno=B.deptno;

create table salary(
grade int primary key,
losal int,
hisal int
);

insert into salary (grade,losal,hisal)
values
(1,700,1200),
(2,1201,1400),
(3,1401,2000),
(4,2001,3000),
(5,3001,9999);

select * from salary;

select count(*) from emp where job="Clerk";

select sal-comm as salary from emp;