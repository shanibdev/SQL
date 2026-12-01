DROP DATABASE IF EXISTS sales_db;
CREATE DATABASE sales_db;
USE sales_db;

-- ---------- Table 1: Customer ----------

-- ---------- Check the data ----------
SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM Discount_Slab;
SELECT * FROM Online_Sales;
SELECT * FROM Store_Sales;

## Q1.
select O.OrderID,C.Name,O.OrderDate from Orders O inner join Customer C on O.CustID = C.CustID;

## Q2.
select C.name,P.ProductName,O.Quantity 
from Orders O inner join Customer C 
on O.custID = C.custID
inner join Product P on O.ProductID = P.ProductID;

## Q3.
select O.OrderID,P.ProductName,P.Category,C.name,C.City
from Orders O inner join Product P on
 O.ProductID = P.ProductID inner join Customer C on O.CustID = C.CustID
 where P.Category ='Electronics';
 
 ## Q4.
 select C.Name,O.Quantity * P.UnitPrice as Total_amount
 from Orders O inner join Customer C on O.CustID = C.CustID
 inner join Product P on O.ProductID = P.ProductID 
 where O.Quantity * P.UnitPrice >50000;
 
 ## Q5.
 select C.name,O.OrderID from Customer C left join Orders O
 on C.CustID = O.CustID;

## Q6.
select C.name from Customer C left join Orders O 
on C.CustID = O.CustID where O.OrderID is null;

##Q7.
select C.name , COUNT(O.OrderID) as TotalOrders
from Customer C left join Orders O on C.CustID = O.CustID
Group By C.CustID,C.name;

## Q8.
SELECT
    C.Name,
    IFNULL(CAST(O.OrderID AS CHAR), 'No Order') AS OrderID
FROM Customer C
LEFT JOIN Orders O
ON C.CustID = O.CustID;

## Q9.
select P.ProductName,O.OrderID from 
Product P RIGHT JOIN Orders O on 
P.ProductID = O.ProductID;

## Q10.
select P.ProductName,O.OrderID from Orders O RIGHT JOIN 
Product P on P.ProductID = O.ProductID
where O.OrderID is null;

## Q11.
select P.ProductName,COALESCE(SUM(O.Quantity),0) as TotalQuantitySold
from Orders O RIGHT JOIN Product P on 
P.ProductID = O.ProductID group by P.productID,P.ProductName;

## Q12.
select C.name,O.OrderID from Customer C left Join
Orders O on C.CustID = O.CustID
union
select C.name,O.OrderId from Customer C Right Join
Orders O on C.CustID = O.CustID;

##Q13)
select C.name,C.CustID,O.OrderID
from Customer C left join Orders O
on C.CustID = O.CustID where
O.OrderID is null
union
select C.name,C.CustID, O.OrderID
from Customer C right join Orders O
on C.CustID = O.CustID where C.CustID is null;

##Q14)
select P.ProductName , S.SlabName
from Product p cross join Discount_slab S;

##Q15)
select P.ProductName,S.SlabName,P.Unitprice,
S.DiscountPct, P.Unitprice -(P.Unitprice*S.DiscountPct/100)as DiscountedPrice
from Product P cross join Discount_slab S;

##Q16)
select COUNT(*) as TotalRows
from Product cross join Discount_slab;

##Q17)
select C.Name AS Customer_Name,
R.Name AS Referred_BY from Customer C left
join Customer R on C.CustID = R.ReferredBy;

##Q18)
select C.Name from Customer C left join
Customer R on C.CustID = R.ReferredBY
where R.CustID is Null;

##Q19)
select R.name as Referrer_name,
COUNT(C.CustID) as Total_referred
from Customer R join Customer C
on R.CustID = C.ReferredBy
Group by R.CustID, R.Name;

##Q20)
select C1.Name as Customer1,
C2.Name as Customer2,
C1.City from Customer C1
join Customer C2 on C1.City = C2.City
AND C1.CustID < C2.CustID;

##Q21)
select productName, City, amount
from Online_Sales
union
select productName,City,amount
from Store_sales;

##Q22)
select ProductName,City,amount
from Online_sales
union all
select ProductName, City,amount
from Store_sales;

##Q23)
#union (remove duplicates)
#union all(contains duplicates)

#Q24)
select ProductName,City,Amount,
"Online" as channel from Online_Sales
UNION ALL
select ProductName, City, Amount,
"Store" as channel from Store_sales;

##25)
select SUM(Amount) as Total_Sales
from( select Amount from Online_sales
      union all
      select Amount from Store_Sales) as All_Sales;

##Q26)
select city from Online_Sales
union 
select city from Store_sales
Order by city ASC;

##Q27)
select ProductName,Round(UnitPrice,0) as Rounded_Price
from Product;

##Q28)
select ProductName,Unitprice,
 Ceil(Unitprice) as Rounded_Up,
 Floor(UnitPrice) as Rounded_down
from product;

##Q29)
select o.OrderID,p.ProductName,o.Quantity,
p.UnitPrice,o.DiscountPct,
ROUND((o.Quantity*p.UnitPrice)-((o.Quantity*p.UnitPrice)*o.DiscountPct /100),2
)as Final_amount from Orders o join Product p on o.ProductID = p.productID;

##Q30)
select ProductName,UnitPrice,ROUND(Unitprice*18/100,2) as GST_amount
from product;

##Q31)
select name,age,ABS(age-35)as Age_difference from Customer;

##Q32)
select OrderID,Quantity,power(Quantity,2) as Square_quantity from orders;

##Q33)
select ROUND(avg(unitPrice),2) 
as average_UnitPrice from Product;

##Q34)
select upper(name),lower(city) from customer;

##Q35)
select name, length(name) as name_length from customer;
##Q36)
select name,length(name)as name_length
from customer Order by length(name) Desc
limit 1;

##Q37)
select 
    CONCAT(name,"-",city)as Customer_details
    from Customer;

##Q38)
select ProductName, LEFT(ProductName,3) as First_3_character
from product;

##Q39)
select name,Email,SUBSTRING_INDEX(Email,'@',1) as username
from customer;

##Q40)
select *  from customer where Email like '%shopzone' and 
(name like 'A%' or name like 'P%');