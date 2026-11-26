use employe;
CREATE TABLE Products (
    ProductID   INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category    VARCHAR(30),
    Price       INT
);

CREATE TABLE Sales2 (
    SaleID       INT PRIMARY KEY,
    SaleDate     DATE,
    CustomerName VARCHAR(50),
    City         VARCHAR(30),
    ProductID    INT,
    Quantity     INT,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES
    (1, 'Laptop', 'Electronics', 55000),
    (2, 'Smartphone', 'Electronics', 18000),
    (3, 'Tablet', 'Electronics', 22000),
    (4, 'Headphones', 'Accessories', 1500),
    (5, 'Keyboard', 'Accessories', 800),
    (6, 'Mouse', 'Accessories', 500),
    (7, 'Notebook', 'Stationery', 60),
    (8, 'Pen Pack', 'Stationery', 120);

INSERT INTO Sales2 (SaleID, SaleDate, CustomerName, City, ProductID, Quantity) VALUES
    (1, '2026-10-01', 'Arjun Nair', 'Kochi', 2, 1),
    (2, '2026-10-01', 'Sneha Menon', 'Thrissur', 4, 2),
    (3, '2026-10-02', 'Rahul Varma', 'Kozhikode', 1, 1),
    (4, '2026-10-03', 'Fathima Noor', 'Kannur', 5, 1),
    (5, '2026-10-04', 'Divya Raj', 'Kochi', 7, 10),
    (6, '2026-10-05', 'Mohammed Ashraf', 'Kozhikode', 6, 3),
    (7, '2026-10-07', 'Anjali Krishnan', 'Thrissur', 3, 1),
    (8, '2026-10-08', 'Suresh Kumar', 'Kochi', 8, 5),
    (9, '2026-10-10', 'Remya Thomas', 'Kannur', 4, 1),
    (10, '2026-10-12', 'Nikhil George', 'Kochi', 2, 2),
    (11, '2026-10-15', 'Aisha Beegum', 'Kozhikode', 7, 20),
    (12, '2026-10-18', 'Joseph Mathew', 'Thrissur', 5, 2),
    (13, '2026-10-20', 'Meera Nambiar', 'Kochi', 1, 1),
    (14, '2026-10-22', 'Hari Krishnan', 'Kannur', 6, 4),
    (15, '2026-10-25', 'Neha Sharma', 'Kozhikode', 2, 1),
    (16, '2026-10-28', 'Adil Rahman', 'Kochi', 8, 3),
    (17, '2026-11-02', 'Priya Das', 'Thrissur', 4, 3),
    (18, '2026-11-05', 'Kiran Babu', 'Kochi', 3, 1),
    (19, '2026-11-08', 'Arjun Nair', 'Kochi', 6, 2),
    (20, '2026-11-10', 'Sneha Menon', 'Thrissur', 2, 1);

SELECT * FROM Products;
SELECT * FROM Sales2;

##Q1)
create view electronics_product as select 
ProductID,ProductName,Price from Products
where Category = 'Electronics';

select * from electronics_product;

##Q2)
create view Kochi_Sales as select 
SaleID , CustomerName , ProductID ,
Quantity from Sales2 where city = 'Kochi';

select * from Kochi_Sales;

##Q3)
create view Bulk_sales as select
SaleID , CustomerName , City , Quantity
from Sales2 where Quantity >=3;

select * from Bulk_sales;

##Q4)
select * from electronics_product where 
Price > 20000;

##Q5)
Drop view Bulk_sales;
select * from Bulk_sales;

##Q6)
create view sales_details as select
S.SaleID,S.CustomerName,P.ProductName,S.Quantity,P.Price
,(S.Quantity*P.Price) as Total_amount from Sales2 S
join Products P on P.ProductID = S.ProductID;

select * from sales_details;

##Q7)
select SUM(Total_amount) as TotalSales
from sales_details;

##Q8)
create view Category_sales as
SELECT
    p.Category,
    SUM(s.Quantity * p.Price) AS TotalSales
FROM Sales2 s
JOIN Products p
ON s.ProductID = p.ProductID
GROUP BY p.Category;

select * from category_sales;

##Q9)
create view city_sales as select 
s.City,Count(s.SaleID) as TotalOrder,
SUM(s.Quantity) as TotalQuantity from 
Sales2 s join Products p on P.ProductID = s.ProductID
Group by s.city;
select * from city_sales;
Drop table Sales2;
##Q10)
CREATE TABLE sales_log (
    SaleID INT,
    CustomerName VARCHAR(50),
    Action VARCHAR(50)
);
DELIMITER //

CREATE TRIGGER after_sale_insert
AFTER INSERT ON Sales2
FOR EACH ROW
BEGIN
    INSERT INTO sales_log (SaleID, CustomerName, Action)
    VALUES (NEW.SaleID, NEW.CustomerName, 'Sale Added');
END //

DELIMITER ;
INSERT INTO Sales2
(SaleID, SaleDate, CustomerName, City, ProductID, Quantity)
VALUES
(22, '2026-11-12', 'Aisha Beegum', 'Kozhikode', 4, 2);
select * from sales_log;

##Q11)
INSERT INTO Sales2 (SaleID, SaleDate, CustomerName, City, ProductID, Quantity)
VALUES (22, '2026-11-12', 'Aisha Beegum', 'Kozhikode', 4, 2);

select * from sales_log;

##Q12)
DELIMITER //
create Trigger Check_Quantity
before insert on Sales2
For each row
Begin
   If NEW.Quantity <0 THEN
          SET NEW.Quantity =0;
   END IF;
END //

DELIMITER //
insert into Sales2
(SaleID , SaleDate , CustomerName , City , ProductID , Quantity)
values
(23,'2026-11-13', 'Test Customer', 'Kochi', 6, -5);

select SaleID , CustomerName , Quantity from sales2
where SaleID = 23;

##Q13)
create table price_log
(ProductID INT,OLD_Price INT,NEW_Price INT);

DELIMITER //
create trigger Price_update_log
after update on products
for each row
Begin
   insert into price_log
   values
   (OLD.ProductID , OLD.Price , NEW.Price);
END //

DElIMITER ;

UPDATE Products SET Price = 1000
where ProductID = 6;

select * from price_log;
   
drop trigger if exists price_update_log;

##Q14)

##Q15)
Drop Trigger check_Quantity;

##Q16
Create Index idx_Customer_name
on sales2(customerName);
select * from sales2;
##Q17)
select * from Sales2 where
CustomerName = 'Arjun Nair';

##Q18)
create index idx_city_product
on Sales2(city,ProductID);

select * from sales2 where city = 'Kochi'
and ProductID = 2;

##Q19)
EXPLAIN select * from Sales2 where
CustomerName = 'Arjun Nair';

Drop index idx_Customer_name on Sales2;

##Q20)
# index helps the database find data faster


