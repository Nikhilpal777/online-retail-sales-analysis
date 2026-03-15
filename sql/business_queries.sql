
CREATE TABLE product_sales (
InvoiceNo VARCHAR(20),
StockCode VARCHAR(20),
Description TEXT,
Quantity INT,
InvoiceDate TEXT,
UnitPrice NUMERIC(10,2),
CustomerID INT,
Country VARCHAR(50),
Revenue NUMERIC(10,2),
Month VARCHAR(10),
MonthNo INT,
Day VARCHAR(10),
Hour INT
);


ALTER TABLE product_sales
ALTER COLUMN InvoiceDate TYPE TEXT;

SET datestyle = 'ISO, DMY';

CREATE TABLE customer_sales (
InvoiceNo VARCHAR(20),
StockCode VARCHAR(20),
Description TEXT,
Quantity INT,
InvoiceDate TEXT,
UnitPrice FLOAT,
CustomerID INT,
Country VARCHAR(50),
Revenue FLOAT,
Month VARCHAR(10),
MonthNo INT,
Day VARCHAR(10),
Hour INT
);

SELECT COUNT(*) FROM customer_sales;

ALTER TABLE product_sales
ALTER COLUMN invoicedate TYPE TIMESTAMP
USING invoicedate::timestamp;

SELECT * 
FROM product_sales
LIMIT 10;

SELECT * 
FROM customer_sales
LIMIT 10;

-- 1.How much total revenue did the store generate?

SELECT SUM(revenue) AS total_revenue
FROM product_sales;

-- 2.How many total transactions occurred?

SELECT COUNT(DISTINCT(invoiceno)) AS transactions_occurred
FROM product_sales;

-- 3.Which products generate the most money?

SELECT description,SUM(revenue) AS product_revenue
FROM product_sales
GROUP BY description
ORDER BY SUM(revenue) DESC
LIMIT 10;

-- 4.Which products sell the most units?

SELECT description,SUM(quantity) AS total_quantity
FROM product_sales
GROUP BY description
ORDER BY SUM(quantity) DESC
LIMIT 10;

-- 5.Which country generates the highest revenue?

SELECT country,SUM(revenue)
FROM product_sales
GROUP BY country 
ORDER BY SUM(revenue) DESC;

-- 6.How does revenue change month by month?

SELECT month,monthno,EXTRACT(YEAR FROM invoicedate) AS year,SUM(revenue) AS monthly_revenue
FROM product_sales
GROUP BY month,monthno,EXTRACT(YEAR FROM invoicedate)
ORDER BY year,monthno;

-- 7.At what hour do most purchases occur?

SELECT hour,count(invoiceno) AS purchase_occur
FROM product_sales
GROUP BY hour
ORDER BY purchase_occur DESC;

-- 8.What is the average revenue per order?

WITH product2 AS
(
SELECT invoiceno,SUM(revenue) AS total_revenue
FROM product_sales
GROUP BY invoiceno)

SELECT ROUND(AVG(total_revenue),2)
FROM product2;

-- 9.Which countries have the most orders?

SELECT country,COUNT(DISTINCT(invoiceno)) AS total_orders
FROM product_sales
GROUP BY country
ORDER BY total_orders DESC;

-- Customer Analysis

-- 1.Which customers spend the most?

SELECT customerid,
ROUND(SUM(revenue)::numeric,2) AS user_revenue
FROM customer_sales
GROUP BY customerid
ORDER BY user_revenue DESC
LIMIT 10;

-- 2.Which customers purchased more than once?

SELECT customerid,COUNT(DISTINCT(invoiceno)) AS purchase
FROM customer_sales
GROUP BY customerid
HAVING COUNT(DISTINCT(invoiceno)) > 1
ORDER BY purchase DESC;

-- 3.Which customers place the most orders?

SELECT customerid,COUNT(DISTINCT(invoiceno)) AS purchase
FROM customer_sales
GROUP BY customerid
ORDER BY purchase DESC;

