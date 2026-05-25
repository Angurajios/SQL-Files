create database EmployeeDetails;

create table Employees(
employeeID char(6),
employeeName varchar(30),
employeeAge int,
employeeDesignation varchar(30));


insert into Employees values
('E40001','ANGURAJ SELVAM',26,'ASSOSICATE PROGRAMMER'),
('E40002','SUSENA SEKAR',31,'SENIOR IOS DEVELOPER'),
('E40003','YUVARANI GANESHAN',32,'SENIOR IOS DEVELOPER');

insert into Employees values
('E4004','PARTHIBAN MEENAKSHI',26,'TEAM LEAD');

alter table Employees modify column yearOfExp decimal(4,2);

update Employees set yearOfExp = 10.2 where employeeId = 'E40002';

update Employees set yearOfExp = 11 where employeeName = 'PARTHIBAN MEENAKSHI';

update Employees set yearOfExp = 8 where employeeDesignation = 'SENIOR IOS DEVELOPER' and employeeAge = '32';

update Employees set  employeeId = 'E40004' where  employeeName = 'PARTHIBAN MEENAKSHI';

select * from Employees where yearOfExp > 3;

alter table Employees rename column employeeDesignation to employeePosition;

delete from Employees where employeeName = 'PARTHIBAN MEENAKSHI';

select * from Employees;