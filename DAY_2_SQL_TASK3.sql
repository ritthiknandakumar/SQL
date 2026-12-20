-- ONLINE FOOD DELIVERY MANAGEMENT
create database foodsDB;
use foodsDB;
create table FoodOrders(
OrderID int,CustomerName varchar(50),Restaurant varchar(50),
Amount int,DeliveryFee int,status varchar(30),
Rating decimal(2,1));
insert into FoodOrders values
(301,"Arun","Pizza Hub",850,40,"Delivered",4.5),
(302,"Priya","Burer King",450,30,"Delivered",4.2),
(303,"Kavin","Spice Kitchen",1200,50,"Delivered",NULL),
(304,"Divya","Pizza Hub",950,40,"Delivered",4.8),
(305,"Ravi","Royal Biryani",650,35,"Pending",NULL),
(306,"Meena","Burger King",300,25,"Delivered",3.8),
(307,"Suresh","Spice Kitchen",1500,60,"Delivered",4.9),
(308,"kavya","Royal Biryani",750,35,"Cancelled",NULL),
(309,"Rajesh","Pizza Hub",1800,70,"Delivered",4.7),
(310,"Anitha","Space Kitchen",550,30,"Pending",NULL);
SELECT * FROM FoodOrders;
select * from FoodOrders
where amount between 500 and 1500
and status="Delivered"
and rating >= 4.5
and Restaurant != "Burger King";
SELECT CustomerName,Restaurant,
(Amount + DeliveryFee) AS Total_Payable
FROM FoodOrders
WHERE Status = 'Delivered'
ORDER BY Total_Payable DESC
LIMIT 3; 
SELECT SUM(Amount + DeliveryFee) AS Total_Revenue, 
AVG(Amount) ,MAX(Amount) ,
COUNT(*) 
FROM FoodOrders
WHERE Status = 'Delivered'
AND Restaurant IN ('Pizza Hub', 'Spice Kitchen');
select * from FoodOrders 
where restaurant like "p%" or restaurant like "%kitchen"
and rating is not NULL
and DeliveryFee > 30
order by rating desc,Amount asc ;
set SQL_SAFE_UPDATES=0;
update FoodOrders 
set DeliveryFee=0
where status="Delivered"
and amount>1000
and rating > 4.5;
delete from FoodOrders
where status="cancelled"
and rating is NULL
and amount < 1000;
