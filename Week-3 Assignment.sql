CREATE DATABASE superstore_db;
USE superstore_db;

SHOW TABLES;

SELECT *
FROM `sample - superstore`
LIMIT 10;

CREATE TABLE customers AS
SELECT DISTINCT
    `Customer ID`,
    `Customer Name`
FROM `sample - superstore`;

CREATE TABLE products AS
SELECT DISTINCT
    `Product ID`,
    `Product Name`,
    Category
FROM `sample - superstore`;

CREATE TABLE orders AS
SELECT
    `Order ID`,
    `Customer ID`,
    `Product ID`,
    Sales,
    Quantity,
    Profit,
    `Order Date`
FROM `sample - superstore`;

SELECT *
FROM orders
WHERE Sales >
(
    SELECT AVG(Sales)
    FROM orders
);

SELECT *
FROM orders o
WHERE Sales =
(
    SELECT MAX(Sales)
    FROM orders
    WHERE `Customer ID` = o.`Customer ID`
);

WITH customer_sales AS
(
    SELECT
        `Customer ID`,
        SUM(Sales) AS Total_Sales
    FROM orders
    GROUP BY `Customer ID`
)

SELECT *
FROM customer_sales;

SELECT
    `Customer ID`,
    Sales,
    ROW_NUMBER() OVER
    (
        PARTITION BY `Customer ID`
        ORDER BY Sales DESC
    ) AS Row_Num
FROM orders;

SELECT
    `Customer ID`,
    SUM(Sales) AS Total_Sales,

    RANK() OVER
    (
        ORDER BY SUM(Sales) DESC
    ) AS Customer_Rank

FROM orders
GROUP BY `Customer ID`;

WITH customer_sales AS
(
    SELECT
        `Customer ID`,
        SUM(Sales) AS Total_Sales
    FROM orders
    GROUP BY `Customer ID`
)

SELECT
    c.`Customer Name`,
    cs.Total_Sales,

    RANK() OVER
    (
        ORDER BY cs.Total_Sales DESC
    ) AS Sales_Rank

FROM customer_sales cs
JOIN customers c
ON cs.`Customer ID` = c.`Customer ID`;

WITH customer_sales AS
(
    SELECT
        `Customer ID`,
        SUM(Sales) AS Total_Sales
    FROM orders
    GROUP BY `Customer ID`
)

SELECT *
FROM customer_sales
ORDER BY Total_Sales DESC
LIMIT 10;

WITH customer_sales AS
(
    SELECT
        `Customer ID`,
        SUM(Sales) AS Total_Sales
    FROM orders
    GROUP BY `Customer ID`
)

SELECT *
FROM customer_sales
ORDER BY Total_Sales ASC
LIMIT 10;

SELECT
    `Customer ID`,
    COUNT(`Order ID`) AS Order_Count
FROM orders
GROUP BY `Customer ID`
HAVING COUNT(`Order ID`) = 1;

WITH customer_sales AS
(
    SELECT
        `Customer ID`,
        SUM(Sales) AS Total_Sales
    FROM orders
    GROUP BY `Customer ID`
)

SELECT *
FROM customer_sales
WHERE Total_Sales >
(
    SELECT AVG(Total_Sales)
    FROM customer_sales
);