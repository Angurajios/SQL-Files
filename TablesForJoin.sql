create database tables;

create table employee(
empID int primary key,
name varchar(30),
deptId int);

create table departments(
deptId int,
deptName varchar(30)
);

insert into employee values(1,'pradeep',101),
(2,'hamanth',102),
(3,'karthick',103),
(4,'Tharun',null);

insert into departments values (101,'HR'),
(102,'IT'),
(104,'Finance');

update departments set deptId = 104 where deptName = 'Finance';

select e.name,d.deptName from employee e 
inner join departments d 
on e.deptId = d.deptId;


select e.name,d.deptName from employee e
left join departments d
on e.deptId = d.deptId;

select e.name,d.deptName from employee e
right join departments d
on e.deptId = d.deptId;


select e.name,d.deptName from employee e
left join departments d
on e.deptId = d.deptId
union
select e.name,d.deptName from employee e
right join departments d
on e.deptId = d.deptId;




