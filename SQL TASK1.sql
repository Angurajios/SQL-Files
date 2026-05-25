create database Tasks;

create table customer(
cutomerID int primary key,
CustomerName varchar(50),
customerAddress varchar(50),
city varchar(20),
state varchar(20),
zipcode varchar(20));

alter table customer rename column cutomerID to customerID;
alter table customer modify column customerID  int auto_increment;
alter table customer modify column zipcode int;
insert into customer (CustomerName,customerAddress,city,state,zipcode) values ('anu','240, raj street','ukkadam','TN',245042),
('steve','123 lakeview street','kochi','KL',453210),
('sranvani','340, reddy street','hitechcity','TG',2345042),
('barsha','240, lal street','ahmedabad','GT',654321);

alter table customer rename column customerAddress to Address;

alter table customer add column mobileNumber int;

SELECT * FROM customer WHERE mobileNumber IS NULL;

ALTER TABLE customer MODIFY mobileNumber BIGINT;


insert into customer (CustomerName,Address,city,state,zipcode,mobileNumber) values
('Aarav Sharma',  '12 Park Street',   'Mumbai',    'Maharashtra', 400001, 9876543210),
('Priya Patel',   '45 Lake View',     'Ahmedabad', 'Gujarat',     380015, 9898989898),
('Ravi Kumar',    '78 Hill Road',     'Delhi',     'Delhi',       110001, 9812345678),
('Sneha Reddy',   '22 MG Road',       'Hyderabad', 'Telangana',   500081, 9845098450),
('Vikram Singh',  '5 Residency Road', 'Bengaluru', 'Karnataka',   560025, 9900990099),
('Meena Joshi',   '99 FC Road',       'Pune',      'Karnataka',   411004, 9833333333);

select * from customer;



update customer set mobileNumber = 9767543212 where CustomerName = 'Ravi Kumar';

SELECT DISTINCT * FROM customer WHERE state = 'Karnataka';

select customerId,customerName from customer where customerId > 3;

alter table customer drop column mobileNumber;

truncate table customer;



