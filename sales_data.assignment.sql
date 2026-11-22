create database sales_data;
use sales_data;
select * from sales;
show tables;
## FOR SHOWING ONLY NEEDED COLUMNS FROM SALES 
select customer,product,price from sales;
## Q3.
select distinct city from sales;
## Q4.
select distinct product from sales;
## Q5.

## Q6.
select * from sales where  city='kochi';
## Q7.
select * from sales where price>5000;
## Q8.
select * from sales where quantity >= 5;
## Q9.
select * from sales where status='Delivered';
## Q10.
select * from sales where category ='electronics' and quantity >1;
## Q11.
select * from sales where paymentmode in ('UPI' , 'Card');
## Q12.
select * from sales where not paymentmode = 'Cash';
## Q13.
select * from sales where city in ('Kochi','Calicut','Thrissur');
## Q14.
select * from sales where city not in ('Kochi','Calicut','Thrissur');
## Q15.
select * from sales where SaleDate between '2026-03-1' and '2026-03-31'; 
## Q16.
select * from sales where price <1000 or price >1000;
## Q17.
select price * quantity as Total_amount from sales;
## Q18.
select customer,(price * quantity * discount/100) as 'discount amount' from sales;
## Q19.
select customer,Product, Price*Quantity - ((Price * Quantity) * Discount/100) as FinalAmount from sales;
## Q20.
select product,price, (price*18/100) as PriceWithGst from sales where category = 'Electronics';
## Q21.
select customer,product,(price*Quantity) as TotalAmount from sales where (status = 'Delivered'and
(price * quantity) >1000);
## Q22.
select * from sales where email ='';
## Q23.
update sales set email = Null where email ='';
SET SQL_SAFE_UPDATES = 0;
select * from sales where email is not Null;
## Q24.
select * from sales where customer like 'S%';
## Q25.
select * from sales where customer like '%A';
## Q26.
select * from sales where product like '%Desk%';
## Q27.
select * from sales where customer like '_run';
## Q28.
select * from sales where customer not like 'A%';
## Q29.
select * from sales where status = 'delivered' and city in ('kochi','calicut')
 and email is not Null and email <> ''and discount >=10;
## Q30.
select customer,product,(price * quantity)as TotalAmount from sales where customer like 'A%'or customer like'S%' 
and category in ('electronics','accessories') and (price*quantity)>3000;
## Q31.
select * from sales where status = 'cancelled' or status = 'returned' and (price * quantity)>2000 ;
## Q32.
SELECT Customer, Product, Price * Quantity - (Price * Quantity * Discount / 100) AS FinalAmount FROM Sales
 WHERE Category IN ('Furniture', 'Electronics')AND PaymentMode = 'UPI'
 AND Quantity BETWEEN 2 AND 4 AND Status = 'Delivered';