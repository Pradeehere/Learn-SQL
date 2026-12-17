-- Data Query Language: You are retriveing the data. so u use methods to retrive the data u want based on ur necessities

-- return the names of the country which isnt USA

SELECT * FROM customers;

SELECT * FROM customers 
WHERE country != 'USA';

-- return products where price > 200

SELECT product_name , price as "Product Price" FROM products
WHERE price > 200;

-- prods where stock is > than 0 and price is < 150

SELECT product_name as "Product", stock_quantity as "Stock Qt.", price FROM products 
WHERE stock_quantity > 0 AND price <150;


-- Give me products having 0 as stock qty or price < 150

SELECT * FROM products
WHERE stock_quantity = 0 OR price <150;

SELECT * from products WHERE price BETWEEN 120 and 200;


-- return the products from electronics and books category

SELECT * FROM categories;
SELECT * FROM products;


SELECT product_name FROM products WHERE category_id = 1 or category_id = 2;

-- or 

SELECT * FROM products 
WHERE category_id in (1,2,3,4);

-- product names starting with wireless

INSERT INTO products(
    category_id, product_name, price, stock_quantity)

VALUES(
    '1','Wireless Headphone', '220', '12'
);

SELECT * FROM products WHERE product_name like 'Wireless%'; -- % means -> any text after or before it will be returned

-- remember u made a mistake, always use IS keyword when returning NULL
SELECT * FROM customers WHERE phone is null;

-- see the below query u wil get the question
UPDATE customers SET phone = 'Not Available' WHERE phone is NULL;
SELECT * FROM customers;

-- or 

SELECT first_name, last_name, COALESCE(phone , 'Not There'), COALESCE( city, 'No city')
 FROM customers;

 -- num of products from cheapest to most expensive order

SELECT * FROM products;

SELECT  product_name as name , price 
FROM products
ORDER BY  price  ASC;


 -- num of products from cheapest to most expensive order for each category

 SELECT  * FROM products 
ORDER BY category_id, price ASC;

-- top 5 most expensive prods
SELECT *  
FROM products 
ORDER BY price DESC LIMIT 5;

-- Pagintation
SELECT * FROM products 
ORDER BY product_id
LIMIT 5
offset 5; -- kitne rows ko skip karna hai, usko mention karenge

-- it can be used in frontend, when it send request to obtain page 1. backend uses this forula to calculate the offset
-- page 1: off = 0
-- page 2: off = 10
-- page 3: off = 20

-- offset = (pageNumber - 1) * 10: offsetValue

