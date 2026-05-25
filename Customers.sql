create table customers(
customerID int primary key auto_increment,
customerName varchar(30) not null,
city varchar(30));


insert into customers values (1,"Alice","Mumbai");

insert into customers (customerName,city) values ("Bob","pune"),
("charlie","Banglore"),
("David","Mumbai");

select * from customers;
-- Question 1--
select * from customers where city = 'Mumbai';

-- Question 3--
insert into customers(customerName,city) values ("Frank","chennai");

alter table customers rename column customerID to customer_id;

insert into customers (customerName,city) values("Eva", "Delhi");


