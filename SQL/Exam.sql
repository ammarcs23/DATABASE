create database company;

use company;

create table employee(
empno int,
ename varchar(50),
deptno int,
dname varchar(50),
loc varchar(50)
);


insert into employee (empno,ename,deptno,dname,loc)
values
(7782,"Clark",10,"Accounting","loc")