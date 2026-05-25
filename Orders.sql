

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE
);

-- INSERT DATA
INSERT INTO Orders (order_id, customer_id, product_id, quantity, order_date) VALUES
(201, 1, 101, 1, '2024-06-01'),
(202, 2, 102, 2, '2024-06-02'),
(203, 1, 103, 3, '2024-06-03'),
(204, 3, 101, 1, '2024-06-04'),
(205, 4, 105, 2, '2024-06-05'),
(206, 5, 104, 1, '2024-06-06'),
(207, 3, 102, 1, '2024-06-07'),
(208, 1, 105, 1, '2024-06-08');

select * from Orders;

-- Question 4 --
select * from Orders where quantity > 1;

-- Question 5 --
select product_id,sum(quantity) as total_quantity from Orders
group by product_id;

-- Question 6 --

-- After Foreign Key--

alter table Orders add constraint foreign key(customer_id) references Customers(customer_id);

select c.customerName,sum(o.quantity) as sumOFQuant from  customers c, Orders o
where c.customer_id = o.customer_id
group by c.customerName
order by sumOFQuant desc
limit 1;

-- only by customerID--
select customer_Id, sum(quantity) from Orders
group by customer_id
order by sum(quantity) desc;

-- subQuery--
SELECT customerName 
FROM Customers
WHERE customer_id = (
    SELECT customer_id
    FROM Orders
     GROUP BY customer_id
    ORDER BY SUM(quantity) DESC
    LIMIT 1
);

-- Using Joins--
select c.customerName,SUM(quantity) as sumOFQuant from customers c
join Orders o on c.customer_id = o.customer_id
GROUP BY c.customer_id 
HAVING sumOFQuant > 1
ORDER BY sumOFQuant DESC;

-- Question 7--

alter table Orders add constraint foreign key(product_id) references products(productID);

select p. productName, p.productID,sum(p.price*o.quantity) as total_revenue from products p,Orders o
where p.productID = o.product_id
group by p.productID;

-- Question 8--
select c.customerName,o.order_id from customers c
left join Orders o
on c.customer_id = o.customer_id;

-- Question 9--

select c.customerName,o.order_id,o.order_date,sum(o.quantity) as sumOFQuantOrdered from  customers c, Orders o
where c.customer_id = o.customer_id
group by c.customer_id, o. order_id
order by o.order_date;


-- Question 10

delimiter $$

create procedure getTotalQuantiyOrderedByCustomer(in cust_id int)
begin
select c.customer_id,c.customerName,count(o.order_id) as TotalQuantiyOrderedByCustomer from Orders o ,customers c
where c.customer_id = o.customer_id
group by c. customer_ID
having c.customer_id = cust_id;
end $$
delimiter ;


call getTotalQuantiyOrderedByCustomer(1);

select customer_id,sum(quantity) as TotalQuantiyByCustomer from Orders 
where customer_id = 1;


