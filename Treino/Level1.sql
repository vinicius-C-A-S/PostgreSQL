-- Active: 1792190267928@@127.0.0.1@5432@northwind@public
SELECT
    product_name,
    unit_price,
    units_in_stock
FROM
    products
ORDER BY
    unit_price DESC
LIMIT 10;

SELECT
    company_name,
    city,
    country,
    phone
FROM
    customers
WHERE country = 'Brazil';

SELECT 
    order_id,
    customer_id,
    order_date
FROM 
    orders
ORDER BY order_date DESC
LIMIT 20;

SELECT 
    product_name,
    unit_price
FROM products
WHERE discontinued = 1;

SELECT
    product_name,
    unit_price
FROM
    products
WHERE unit_price BETWEEN 20 AND 50;

SELECT
    company_name,
    city,
    country
FROM
    customers
WHERE city IN ('Sao Paulo', 'Rio de Janeiro');

SELECT
    product_name,
    units_in_stock
FROM 
    products
WHERE units_in_stock < 10
ORDER BY units_in_stock ASC ;