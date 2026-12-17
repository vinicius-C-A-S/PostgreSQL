SELECT company_name,
LOWER(company_name) AS lowercase_name,
UPPER(company_name) AS uppercase_name
FROM
customers;

SELECT product_name,
LENGTH(product_name) AS size
FROM
products
WHERE
LENGTH(product_name) > 20;

--substring é usado para extrair parte de uma string
SELECT company_name,
SUBSTRING(company_name FROM 1 FOR 3)AS prefix
FROM customers;

--Replace manipula e substitui as strings
SELECT company_name,
REPLACE (company_name, 'LTD', 'Limited') AS edited_name
FROM suppliers
WHERE
 company_name LIKE '%Ltd%';
 
 --Position
 SELECT company_name,
 POSITION('Market' IN company_name) AS poisition
 FROM customers
 WHERE company_name ILIKE '%Market%';

 --INITCAP usada para converter a primeira letra de cada palavra em uma string para maiúscula, enquanto converte todas as outras dentro
 -- da palavra para minúscula.
 SELECT
 LOWER(first_name ||' '|| last_name) AS original_name,
 INITCAP(LOWER(first_name ||' '|| last_name))AS formatted_name
 FROM employees;

 