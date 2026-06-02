create database ecommerce_project;

use ecommerce_project;

CREATE TABLE customers (
    customer_id VARCHAR(20),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(20),
    age_group VARCHAR(30),
    signup_date DATE,
    country VARCHAR(50),
    product_id VARCHAR(20),
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    order_id VARCHAR(20),
    order_date DATE,
    order_status VARCHAR(30),
    payment_method VARCHAR(50),
    rating INT,
    review_text VARCHAR(100),
    review_id VARCHAR(20),
    review_date DATE
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS Total_Records
FROM customers;

SELECT * FROM customers LIMIT 10;

SELECT COUNT(*) AS Total_Records
FROM customers;

SELECT first_name, last_name
FROM customers;

SELECT product_name, category, unit_price
FROM customers;

SELECT *
FROM customers
WHERE order_status = 'Delivered';

SELECT *
FROM customers
WHERE category = 'Electronics';

SELECT *
FROM customers
WHERE unit_price > 100;

SELECT product_name, unit_price
FROM customers
ORDER BY unit_price DESC;

SELECT product_name, rating
FROM customers
ORDER BY rating ASC;

SELECT country,
       COUNT(order_id) AS Total_Orders
FROM customers
GROUP BY country
ORDER BY Total_Orders DESC;

SELECT category,
       SUM(quantity * unit_price) AS Revenue
FROM customers
GROUP BY category
ORDER BY Revenue DESC;

SELECT category,
       ROUND(AVG(rating),2) AS Avg_Rating
FROM customers
GROUP BY category
ORDER BY Avg_Rating DESC;

SELECT SUM(quantity * unit_price) AS Total_Revenue
FROM customers;

SELECT AVG(unit_price) AS Average_Price
FROM customers;

SELECT MAX(unit_price) AS Highest_Price
FROM customers;

SELECT MIN(unit_price) AS Lowest_Price
FROM customers;

SELECT product_name,
       unit_price
FROM customers
WHERE unit_price >
(
    SELECT AVG(unit_price)
    FROM customers
);

SELECT first_name,
       last_name,
       rating
FROM customers
WHERE rating =
(
    SELECT MAX(rating)
    FROM customers
);

SELECT product_name,
       SUM(quantity) AS Total_Sold
FROM customers
GROUP BY product_name
ORDER BY Total_Sold DESC
LIMIT 10;

SELECT country,
       SUM(quantity * unit_price) AS Revenue
FROM customers
GROUP BY country
ORDER BY Revenue DESC;

SELECT payment_method,
       COUNT(*) AS Usage_Count
FROM customers
GROUP BY payment_method
ORDER BY Usage_Count DESC;

SELECT order_status,
       COUNT(*) AS Total
FROM customers
GROUP BY order_status;

CREATE VIEW revenue_analysis AS
SELECT category,
       SUM(quantity * unit_price) AS Revenue
FROM customers
GROUP BY category;

SELECT * FROM revenue_analysis;

CREATE INDEX idx_country
ON customers(country);

CREATE INDEX idx_category
ON customers(category);

SHOW INDEX FROM customers;