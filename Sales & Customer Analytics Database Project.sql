--	📊 Sales & Customer Analytics Database Project
--		(Amazon / Flipkart–style eCommerce Analytics)

create database sc_analytics;
use sc_analytics;

-- --	1. Database Schema (SQL Part)
-- --	* Create an eCommerce-like database with the following tables:
-- --	* Customers → customer_id, name, gender, location, signup_date
-- --	* Products → product_id, category, sub_category, price
-- --	* Orders → order_id, customer_id, order_date, payment_method, delivery_status
-- --	* Order_Items → order_id, product_id, quantity, total_price
-- --	* Reviews → review_id, customer_id, product_id, rating, review_text, review_date

--	===========================================================================================
--	===========================================================================================
--	===========================================================================================
--	===========================================================================================

--	1. Customer Table -->

create table Customers (
customer_id int primary key auto_increment,
name varchar(100),
gender enum('male', 'female', 'other'),
location varchar(100),
signup_date date
);

desc customers;
select * from customers;

--	===========================================================================================

--	2. Products Table -->

create table Products (
product_id int primary key auto_increment,
category varchar(50),
sub_category varchar(50),
price decimal(10,2)
);

desc Products;
select * from Products;

--	===========================================================================================

--	3. Orders Table -->

create table Orders (
order_id int primary key auto_increment,
customer_id int,
order_date date,
payment_method enum('Credit Card', 'Debit Card', 'UPI', 'COD', 'Wallet'),
delivery_status enum('Delivered', 'Cancelled', 'Returned', 'Pending'),
foreign key(customer_id) references Customers(customer_id)
);

desc customers;
select * from Orders;

--	===========================================================================================

--	4. Order_Items Table -->

create table Order_Items (
order_item_id int primary key auto_increment,
order_id int,
product_id int,
quantity int,
total_price decimal(10,2),
foreign key (order_id) references Orders(order_id),
foreign key (product_id) references Products(product_id)
);

desc order_items;
select * from Order_items;

--	===========================================================================================

--	5. Reviews Table -->

create table Reviews (
review_id int primary key auto_increment,
customer_id int,
product_id int,
rating int check (rating between 1 and 5),
review_text text,
review_date date,
foreign key (customer_id) references Customers(customer_id),
foreign key (product_id) references Products(product_id)
);

desc reviews;
select * from reviews;


--	===========================================================================================
--	===========================================================================================
--	Insert Data in Tables -->

--	1. Customers_Table -->

insert into Customers (name, gender, location, signup_date) values
('Amit Sharma', 'Male', 'Delhi', '2022-01-15'),
('Priya Verma', 'Female', 'Mumbai', '2022-02-20'),
('Rohit Singh', 'Male', 'Bangalore', '2022-03-05'),
('Neha Gupta', 'Female', 'Kolkata', '2022-04-12'),
('Karan Patel', 'Male', 'Chennai', '2022-05-30'),
('Simran Kaur', 'Female', 'Punjab', '2022-06-18'),
('Arjun Mehta', 'Male', 'Hyderabad', '2022-07-22'),
('Anjali Nair', 'Female', 'Kerala', '2022-08-10');

select * from customers;

--	===========================================================================================

--	2. Products_Table  -->

insert into Products (category, sub_category, price) values
('Electronics', 'Mobile', 15000.00),
('Electronics', 'Laptop', 55000.00),
('Fashion', 'Shirt', 1200.00),
('Fashion', 'Shoes', 2500.00),
('Home', 'Mixer Grinder', 4000.00),
('Home', 'Sofa', 20000.00),
('Beauty', 'Perfume', 1500.00),
('Sports', 'Cricket Bat', 3000.00);

select * from products;

--	===========================================================================================

--	3. Orders_Table -->

insert into Orders (customer_id, order_date, payment_method, delivery_status) values
(1, '2023-01-10', 'UPI', 'Delivered'),
(2, '2023-01-15', 'Credit Card', 'Delivered'),
(3, '2023-01-20', 'Debit Card', 'Cancelled'),
(4, '2023-02-05', 'Wallet', 'Delivered'),
(5, '2023-02-10', 'UPI', 'Returned'),
(6, '2023-02-18', 'COD', 'Delivered'),
(7, '2023-03-01', 'Credit Card', 'Delivered'),
(8, '2023-03-08', 'UPI', 'Delivered');

select * from orders;

--	===========================================================================================

--	4. Order_Items Table -->

insert into Order_Items (order_id, product_id, quantity, total_price) values
(1, 1, 1, 15000.00),
(1, 3, 2, 2400.00),
(2, 2, 1, 55000.00),
(2, 4, 1, 2500.00),
(3, 6, 1, 20000.00),  -- Cancelled order
(4, 5, 1, 4000.00),
(5, 7, 2, 3000.00),  -- Returned order
(6, 8, 1, 3000.00),
(7, 1, 1, 15000.00),
(7, 4, 1, 2500.00),
(8, 2, 1, 55000.00);

select * from order_items;

--	===========================================================================================

--	5. Reviews_Table

insert into Reviews (customer_id, product_id, rating, review_text, review_date) values
(1, 1, 5, 'Excellent phone!', '2023-01-15'),
(2, 2, 4, 'Good laptop, battery could be better', '2023-01-20'),
(4, 5, 5, 'Very useful kitchen appliance!', '2023-02-07'),
(6, 8, 3, 'Bat quality is average', '2023-02-20'),
(7, 1, 4, 'Phone is good but little overpriced', '2023-03-02'),
(8, 2, 5, 'Amazing laptop, worth the price', '2023-03-12');

select * from reviews;

--	=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*
--	=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*
--	=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*
--	=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*
--	=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*


--	📊 SQL Queries	-->

--	🥎 Basic Queries

-- 1. Show all customers

select * from customers;

-- 2. Show all products in Electronics category
select * from products where category = 'Electronics';

-- 3. Find total numbers of orders
select count(*) as total_order from orders;

-- 4. List all customers from delhi
select name, location from customers where location = 'Delhi';

--	=============================================================================================  
--	🟡 Intermediate Queries

-- 5. Find total revenue from all deliverd orders
select * from orders;
select * from order_items;

select oi.total_price as total_revenue
from order_items oi
join orders o on oi.order_id = o.order_id
where o.delivery_status = 'Delivered';


-- 6. Get top 5 customers by spending.

select c.name, sum(oi.total_price) as total_spend
from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
where o.delivery_status = 'Delivered'
group by c.name
order by total_spend desc
limit 5;

use sc_analytics;


-- 7. Show monthly revenue (trend).

select * from orders;
desc orders;

select date_format(o.order_date, '%Y-%m') as month, sum(oi.total_price) as revenue
from orders o
join order_items oi on o.order_id = oi.order_id
where o.delivery_status = 'Delivered'
group by month
order by month;


-- 8. Count orders by payment method.

select payment_method, count(*) as total_orders
from orders
group by payment_method;


--	===========================================================================================
--	🟡 Advanced Queries

-- 9. Find best-selling products (by revenue).

select * from products;
select * from order_items;
select * from orders;

select p.category, p.sub_category, sum(oi.total_price) as total_revenue
from products p
join order_items oi on p.product_id = oi.product_id
join orders o on oi.order_id = o.order_id
where o.delivery_status = 'Delivered'
group by p.category, p.sub_category
order by total_revenue desc;



-- 10. Get average product ratings per category.

select * from reviews;

select p.category, round(avg(r.rating),2) as avg_rating
from products p
join reviews r on p.product_id = r.product_id 
group by category
order by avg_rating desc;


-- 11.  Find customers who have never written a review.

select * from customers;
select * from reviews;

select c.name
from customers c
left join reviews r on c.customer_id = r.customer_id
where r.review_id is null;


-- 12. Get customers who placed more than 1 order.
select * from orders;

select c.name, count(o.order_id) as order_count
from customers c
join orders o on c.customer_id = o.customer_id
group by c.name
having count(o.order_id) > 1;


-- 13. Find the most loyal customer (highest number of delivered orders).
select * from orders;

select c.name, count(o.order_id) as total_delivered_orders
from customers c
join orders o on c.customer_id = o.customer_id
where o.delivery_status = 'Delivered'
group by c.name
order by 2 desc
limit 1;


use sc_analytics;

show tables;
select * from customers;
select * from order_items;
select * from orders;
select * from products;
select * from reviews;


-- 14. Customer churn -> customers with no orders in last 60 days

select c.name, max(o.order_date) as last_last_date
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.name
having max(o.order_date) < curdate() - interval 60 day;


 --	===========================================================================================
--	🟡 Pro-Level (interview) Queries

-- 15. RFM Analysis (Recency, Frequency, Monetary).

select c.customer_id, c.name, 
datediff(curdate(), max(o.order_date)) as recency,
count(o.order_date) as frequency,
sum(oi.total_price) as monetary
from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
where o.delivery_status = 'Delivered' 
group by c.customer_id, c.name;


use sc_analytics;
show tables;

select * from customers;
select * from order_items;
select * from orders;
select * from products;
select * from reviews;

-- 16. Rank product by revenue using window functions.

select p.sub_category, sum(oi.total_price) as revenue, 
					   rank() over (order by sum(oi.total_price) desc) as revenue_rank
from products p
join order_items oi on p.product_id = oi.product_id
join orders o on oi.order_id = o.order_id
where o.delivery_status = 'Delivered'
group by p.sub_category;


-- 17. Find the top 3 most reviewed product and its avg rating.

select p.sub_category, count(r.review_id) as reviews_count,
		avg(r.rating) as avg_rating
from products p
join reviews r on p.product_id = r.product_id
group by p.sub_category
order by reviews_count desc
limit 3;



-- 18. Idetify inactive customers (signed up but never ordered).

select c.name, c.location
from customers c
left join Orders o on c.customer_id = o.customer_id
where o.customer_id is null;


-- 20. Revenue lost due to cancelled/returned orders.

select sum(oi.total_price) as lost_revenue
from order_items oi
join orders o on oi.order_id = o.order_id
where o.delivery_status in ('Cancelled', 'Returned');














 










