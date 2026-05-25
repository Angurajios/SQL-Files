create table categories(
categoryId int primary key auto_increment,
categoryName varchar(50),
description varchar(50));

insert into categories(categoryName,description) values('Electronics','Gadgets and devices'),
('clothing','Apparel and accessories'),
('Books', 'printed and digital book');

select * from categories;

create table products(
productID int primary key auto_increment,
productName varchar(100) not null,
price decimal(10,2) not null,
stock int default 0,
categoryId int,
foreign key(categoryId) references categories(categoryId));

insert into products(productName,price,stock,categoryId)values('laptop',999.99,50,1),
('T-shirt',29.99,200,2),
('headphone',149.99,80,1),
('python book',39.99,30,3),
('phone',499.9,60,1);

select * from products;

insert into products(productName,price,stock,categoryId)values('Mystery Item',999.99,50,999.99);

Delete from categories where categoryId = 1;

insert into categories(categoryName,description) values('Furnitures','Table, chairs and more');

select productName,price,categoryId from products;

select p.productName,p.price,p.price,c.categoryName from products p,categories c
where p.categoryId = c.categoryId;

Delete from categories where categoryId = 4;

select c.categoryName,avg(p.stock) from products p,categories c
where p.categoryId = c.categoryId
group by c.categoryName;

select c.categoryName,count(p.productID) from products p,categories c
where p.categoryId = c.categoryId
group by c.categoryName;

select c.categoryName,max(p.price) from products p,categories c
where p.categoryId = c.categoryId
group by c.categoryName;

select c.categoryName,sum(p.price * p.stock) from products p,categories c
where p.categoryId = c.categoryId
group by c.categoryName;



