create table products(
productID int primary key auto_increment,
productName varchar(40) not null,
category varchar(40),
price int);

insert into products values(101,'laptops','computers',60000);

insert into products(productName,category,price) values ('smartPhone','Mobiles',25000),
('Headphone','Accessories',3000),
('SmartWatch','Wearable',7000),
('Monitor','computers',12000);

-- Question 2--
alter table products add constraint price check (price > 0);
-- --

insert into products(productName,category,price) values ("Refridgerator",'Home Appliances',0);

select * from products;