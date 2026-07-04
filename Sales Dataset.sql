SELECT *
FROM sales_data;


SELECT COUNT(*) AS total_orders
FROM sales_data;


SELECT SUM(sales) AS total_revenue
FROM sales_data;


SELECT AVG(sales) AS average_sale
FROM sales_data;

SELECT MAX(sales) AS highest_sale
FROM sales_data;

SELECT MIN(sales) AS lowest_sale
FROM sales_data;

SELECT
    country,
    SUM(sales) AS revenue
FROM sales_data
GROUP BY country
ORDER BY revenue DESC;



SELECT
    year_id,
    SUM(sales) AS revenue
FROM sales_data
GROUP BY year_id
ORDER BY year_id;

SELECT
    month_id,
    SUM(sales) AS revenue
FROM sales_data
GROUP BY month_id
ORDER BY month_id;


SELECT
    productline,
    SUM(sales) AS revenue
FROM sales_data
GROUP BY productline
ORDER BY revenue DESC;


SELECT
    customername,
    SUM(sales) AS total_spent
FROM sales_data
GROUP BY customername
ORDER BY total_spent DESC
LIMIT 10;


SELECT
    dealsize,
    SUM(sales) AS revenue
FROM sales_data
GROUP BY dealsize
ORDER BY revenue DESC;



SELECT
    country,
    COUNT(*) AS total_orders
FROM sales_data
GROUP BY country
ORDER BY total_orders DESC;



SELECT
    customername,
    COUNT(*) AS orders
FROM sales_data
GROUP BY customername
HAVING COUNT(*) > 5
ORDER BY orders DESC;


SELECT
    productcode,
    SUM(sales) AS revenue
FROM sales_data
GROUP BY productcode
ORDER BY revenue DESC
LIMIT 10;
