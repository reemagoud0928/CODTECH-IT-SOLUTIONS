show databases;
create database studentgradingsystem;
show databases;
use studentgradingsystem;

create table students (ID int primary key , Name varchar (100) , department varchar(100) ,age int);
insert into students values 
(101,"Anand","CSE",21),
(102,"Balu","CSE",21),
(103,"Chandu","AIML",22),
(104,"Dhoni","CSE",22),
(105,"Fatima","AIDS",21),
(106,"Gopal","AIDS",23),
(107,"Meera","AIML",21),
(108,"Parth","MECH",20),
(109,"Shivani","EEE",20),
(110,"Yogitha","EEE",21);
select * from students;

create table subjects (subject_ID int primary key ,subject_name varchar(100));
insert into subjects values
(1,"MYSQL"),
(2,"Python");
select * from subjects;

create table marks(marks_ID int primary key , ID int ,subject_ID int , marks int,
foreign key (ID) references students(ID) ,
foreign key (subject_ID) references subjects(subject_ID));
insert into marks values
(1,101,1,52),
(2,102,1,85),
(3,103,1,63),
(4,104,1,96),
(5,105,1,74),
(6,106,1,58),
(7,107,1,56),
(8,108,1,65),
(9,109,1,75),
(10,110,1,62),
(11,101,2,94),
(12,102,2,74),
(13,103,2,59),
(14,104,2,73),
(15,105,2,91),
(16,106,2,82),
(17,107,2,82),
(18,108,2,83),
(19,109,2,67),
(20,110,2,81);
select * from marks;

select students.Name, subjects.subject_name, marks.marks 
from students
join marks on students.ID=marks.ID
join subjects on subjects.subject_ID=marks.subject_ID;

select students.Name,marks,
case 
when marks>=90 then "O"
when marks>=80 then "A+"
when marks>=70 then "A"
when marks>=60 then "B"
when marks>=50 then "C"
else "Fail"
end as Grade 
from students 
join marks on students.ID=marks.ID;

select max(marks) as highest_marks from marks;
select min(marks) as lowest_marks from marks;
select avg(marks) as average_marks from marks;
