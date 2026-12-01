create database college_db;
show tables;
use college_db;
select * from college_db;

create table student_info(sid int primary key,sname varchar(20),age int,
                          email varchar(25),mobile_no int);
create table teacher_info(tid int primary key,tname varchar(25),subject varchar(25),
                          email varchar(25),salary decimal(10,2));
create table  course_info(cid int primary key,cname varchar(25),duration int,
                          fees decimal(5,2));

show tables;
desc student_info;
desc teacher_info;
desc course_info;

-- 8. Add a city column to student_info with a default value of Pune
alter table student_info add city varchar(20)  default "pune";
-- 9. Add a UNIQUE constraint to the email column.
alter table student_info add constraint unique_email unique(email);
alter table teacher_info add constraint unique_email unique(email);
-- 10. Modify the size of the student_name column.
alter table student_info modify sname varchar(50);
-- 11. Change the column name mobile_no to contact_no.
alter table student_info rename column mobile_no To contact_no; 
-- 12. Drop the city column
alter table student_info drop column city;
-- 13. Rename course_info to course_details.
rename table course_info to course_details;
desc course_details;

 







