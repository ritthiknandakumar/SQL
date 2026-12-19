create database e_commerce;
use e_commerce;
create table products(
product_ID int,productName varchar(50),
category varchar(50),price int,
stock int,Rating decimal(2,1),
Discount int 
);
insert into products values 
(101,"Samsung phone","Electronics",25000,15,4.5,10),
(102,"Nike shoes","fashion",3500,25,4.2,15),
(103,"Apple iphone","Electronics",75000,8,4.8,NULL),
(104,"puma T-shirt","Fashion",1200,40,3.9,20),
(105,"Dell Laptop","Electronics",55000,5,4.6,5),
(106,"Wooden chair","furniture",4500,12,4.1,NULL),
(107,"Samsung TV","Electronics",42000,0,4.3,12),
(108,"Office Table","Furniture",8500,10,4.0,8),
(109,"Adidas Shoes","Fashion",5000,18,4.7,10),
(110,"HP Laptop","Electronics",48000,7,4.4,NULL);
select * from products;
select productName,price,Rating from products
where category in("Electronics","Fashion")
and price between 3000 and 60000
and Rating > 4.2
and stock > 0
order by Rating desc;
select * from products
where stock > 0
and category != "furniture"
order by price desc
limit 3;
select min(price),max(price),avg(price),sum(stock) as total_stock
from products 
where category = "Electronics"
and discount is not NULL;
select * from products
where productName like "S%" or productName like "%laptop"
and stock > 0;
set SQL_SAFE_UPDATES=0;
UPDATE products   
set price=price*1.10
where category = "Electronics"
and Rating > 4.4 
and (discount is NULL or discount < 10);
DELETE from products 
where stock = 0 or rating < 4.0 
and price < 1500;
select * from products;









