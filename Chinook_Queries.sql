SELECT COUNT(*) FROM album;

SELECT * FROM artist;

SELECT *
FROM album;

SELECT *
FROM customer;

SELECT COUNT(*)
FROM customer;

SELECT first_name,
       last_name
FROM customer
ORDER BY last_name;

SELECT COUNT(*)
FROM invoice;


SELECT SUM(total) AS total_revenue
FROM invoice;

SELECT AVG(total) AS average_invoice
FROM invoice;

SELECT MAX(total) AS highest_invoice
FROM invoice;

SELECT billing_country,
      SUM(total) AS revenue
FROM invoice
GROUP BY billing_country
ORDER BY revenue DESC;


SELECT
c.customer_id,
c.first_name,
c.last_name,
i.invoice_id,
i.invoice_date,
i.total
FROM customer c
INNER JOIN invoice i
ON c.customer_id = i.customer_id;

SELECT
    c.first_name,
    c.last_name,
    SUM(i.total) AS total_spent
FROM customer c
INNER JOIN invoice i
ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spent DESC;


SELECT
    c.first_name,
    c.last_name,
    SUM(i.total) AS total_spent
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spent DESC
LIMIT 10;

SELECT
    a.title,
    ar.name AS artist
FROM album a
JOIN artist ar
ON a.artist_id = ar.artist_id;

SELECT
    t.name AS track,
    a.title AS album
FROM track t
JOIN album a
ON t.album_id = a.album_id;


SELECT
    t.name AS track,
    g.name AS genre
FROM track t
JOIN genre g
ON t.genre_id = g.genre_id;


SELECT
    c.first_name,
    c.last_name,
    e.first_name AS employee_first_name,
    e.last_name AS employee_last_name
FROM customer c
JOIN employee e
ON c.support_rep_id = e.employee_id;


SELECT
    c.first_name,
    c.last_name,
    i.invoice_id
FROM customer c
LEFT JOIN invoice i
ON c.customer_id = i.customer_id;

SELECT
    c.first_name,
    c.last_name,
    COUNT(i.invoice_id) AS invoices,
    SUM(i.total) AS revenue
FROM customer c
LEFT JOIN invoice i
ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY revenue DESC;


SELECT *
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM invoice
);

SELECT
    first_name,
    last_name
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM invoice
);


SELECT
    name,
    unit_price
FROM track
WHERE unit_price = (
    SELECT MAX(unit_price)
    FROM track
);


SELECT
    customer_id,
    total
FROM invoice
WHERE total >
(
    SELECT AVG(total)
    FROM invoice
);


SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(i.total) AS total_spent,
    RANK() OVER (
        ORDER BY SUM(i.total) DESC
    ) AS spending_rank
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name;

	SELECT
    name,
    unit_price,
    ROW_NUMBER() OVER (
        ORDER BY unit_price DESC
    ) AS row_num
FROM track;


SELECT
    name,
    unit_price,
    RANK() OVER (
        ORDER BY unit_price DESC
    ) AS price_rank
FROM track;



SELECT
    genre_id,
    name,
    unit_price,
    ROW_NUMBER() OVER
    (
        PARTITION BY genre_id
        ORDER BY unit_price DESC
    ) AS genre_rank
FROM track;



SELECT
    billing_country,
    SUM(total) AS revenue
FROM invoice
GROUP BY billing_country
ORDER BY revenue DESC
LIMIT 5;



SELECT
    g.name,
    COUNT(*) AS purchases
FROM invoice_line il
JOIN track t
ON il.track_id = t.track_id
JOIN genre g
ON t.genre_id = g.genre_id
GROUP BY g.name
ORDER BY purchases DESC;



SELECT
    ar.name,
    COUNT(*) AS sales
FROM invoice_line il
JOIN track t
ON il.track_id = t.track_id
JOIN album a
ON t.album_id = a.album_id
JOIN artist ar
ON a.artist_id = ar.artist_id
GROUP BY ar.name
ORDER BY sales DESC;


SELECT
    e.first_name,
    e.last_name,
    SUM(i.total) AS revenue
FROM employee e
JOIN customer c
ON e.employee_id = c.support_rep_id
JOIN invoice i
ON c.customer_id = i.customer_id
GROUP BY
    e.employee_id,
    e.first_name,
    e.last_name
ORDER BY revenue DESC;


SELECT
    c.first_name,
    c.last_name,
    SUM(i.total) AS total_spent
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spent DESC
LIMIT 10;




CREATE INDEX idx_customer_country
ON customer(country);