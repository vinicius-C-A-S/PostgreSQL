SELECT product_name, unit_price,
    unit_price * 2 AS double_price
FROM
    products
LIMIT 5;

SELECT
SUM(freight) AS total_shipping
FROM orders;

SELECT
AVG(unit_price) AS media_price,
MIN(unit_price) AS lowest_price,
MAX(unit_price) AS highest_price
FROM
products;

SELECT
order_id,
product_id,
unit_price,
discount
FROM
order_details
WHERE
discount >0;

SELECT product_id,
quantity, unit_price,
quantity * unit_price AS total_item
FROM order_details
LIMIT 10;

SELECT product_name,
ROUND(unit_price:: numeric, 2) AS rounded_price
FROM products
LIMIT 5;

SELECT 
    product_name,
    unit_price,
    unit_price + 5 AS price_summed,
    unit_price - 3 AS substracted_price,
    unit_price* 1.5 AS increased_price,
    unit_price / 2 AS divided_price
FROM
    products
LIMIT 5;

