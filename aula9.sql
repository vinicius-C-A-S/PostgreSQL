SELECT
    category_id,
    COUNT(*) AS total_produtos
FROM
    products
GROUP BY
    category_id;

SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM
    products p,
    categories c
WHERE
    p.category_id = c.category_id
GROUP BY
    c.category_name
ORDER BY
    total_products DESC;

SELECT
    ship_country,
    COUNT(*) AS occurrences
FROM
    orders
GROUP BY
    ship_country
ORDER BY
    occurrences DESC
LIMIT 1;
