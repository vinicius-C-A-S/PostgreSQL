SELECT product_name, unit_price,(SELECT AVG(unit_price) FROM products) AS preco_medio
FROM
    products
LIMIT 5;

SELECT product_name, unit_price
FROM
    products
WHERE
    unit_price > (SELECT AVG(unit_price) FROM products);

SELECT last_name,(SELECT MAX(employee_id) FROM employees) as highest_salary
FROM
    employees
LIMIT 5;    

SELECT product_name, unit_price
FROM products
WHERE
    unit_price = (SELECT MIN(unit_price) FROM products);

SELECT p.product_name,p.unit_price,(SELECT AVG(unit_price) FROM products) AS average_price
FROM
    products AS p
LIMIT 10;

SELECT DISTINCT country
FROM customers;

SELECT DISTINCT country
FROM suppliers
ORDER BY country;

SELECT 
order_id,
(SELECT COALESCE(company_name, 'Customer not informed')
FROM customers
WHERE customers.customer_id = orders.customer_id) AS customer
FROM
    orders
LIMIT 10;

SELECT product_name
FROM products
WHERE product_name LIKE 'C%';

SELECT company_name
FROM customers
WHERE company_name ILIKE '%food%'; --ILIKE tira o case sensitive fazendo ser tanto minúsculo quanto maiúsculo 