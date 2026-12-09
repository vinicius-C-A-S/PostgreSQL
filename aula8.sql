SELECT product_name, unit_price,
    unit_price * 2 AS double_price
FROM
    products
LIMIT 5;

SELECT
SUM(freight) AS total_shipping
FROM orders;