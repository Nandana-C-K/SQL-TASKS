create database Example;
use Example;
create table courses (
course_id      int primary key,
course_name    varchar(50) not null unique,
duration_week  int,
course_fee     decimal(10,2) not null,
mode           varchar(20)default'offline' );

insert into courses (course_id, course_name, duration_week, course_fee, mode)
values 
(1,'excel', 6, 8500.00, 'offline'),
(2,'power bi', 8, 12000.00, 'online');

insert into courses (course_id, course_name, duration_week, course_fee)
values(3,'sql', 8, 10000.00);

insert into courses (course_id, course_name, duration_week, course_fee)
values (4, 'tablue', 3, 15000.00);

insert into courses (course_id, course_name, duration_week, course_fee,mode)
values (5, 'python', 3, 10000.00,'online');

describe courses;
select *from courses;
delete from courses where course_name ='sql';
truncate table courses;
drop table courses;