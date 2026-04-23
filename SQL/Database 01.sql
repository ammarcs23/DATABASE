Create database ammar;


use ammar;

create table person(
id int primary key,
Name varchar(50),
marks int,
city varchar(50)
);

insert into person (id,Name,marks,city)
values (1,"Ammar",90,"Kotli"),
(2,"Ali",80,"Nakyal"),
(3,"Ahmed",70,"Kotli"),
(4,"Usman",80,"Nakyal"),
(5,"Jawad",70,"Sehnsa"),
(6,"Amir",85,"Nakyal")
;

use ammar;


select * from person;

set SQL_SAFE_UPDATES=0;

update  person
set marks=90
where marks=80;

select * from person;