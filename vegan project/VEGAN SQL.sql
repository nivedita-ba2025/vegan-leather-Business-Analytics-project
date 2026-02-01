create table rm(
order_date varchar(20),
product varchar(100),
main_category varchar(100),
sub_category varchar(100),
sales_rep varchar(50),
city varchar(50),
no_of_units INT,
price decimal(10,2)
);
select * from rm limit 10;
select count (*) FROM rm ;
--- 1.REVENUE BY CITY
SELECT city,
       SUM(price * no_of_units) AS revenue
FROM rm
GROUP BY city
ORDER BY revenue DESC;
----REVENUE BY PRODUCT 
SELECT product,
       SUM(price * no_of_units) AS revenue
FROM rm
GROUP BY product
ORDER BY revenue DESC;
---VEGAN VS SYNTHETIC 
SELECT sub_category,
       SUM(price * no_of_units) AS revenue
FROM rm
GROUP BY sub_category;
---MONTHLY TREND 
SELECT EXTRACT(MONTH FROM TO_DATE(order_date,'YYYY-MM-DD')) AS month,
       SUM(price * no_of_units) AS revenue
FROM rm
GROUP BY month
ORDER BY month;
----- YEARLY TREND 
SELECT EXTRACT(YEAR FROM TO_DATE(order_date,'YYYY-MM-DD')) AS year,
       SUM(price * no_of_units) AS revenue
FROM rm
GROUP BY year
ORDER BY year;


