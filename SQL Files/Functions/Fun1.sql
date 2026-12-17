SELECT
     count(*) as count_total_customer,
     count(phone) as phone_number
from customers;

-- xount of distinct countries
SELECT count( DISTINCT country) FROM customers;

-- total revenue across all orders
SELECT 
  order_item_id,
    quantity,
    unit_price,
    (quantity * unit_price) as selling_price
FROM order_items;

SELECT  sum(quantity * unit_price) as total_rev FROM order_items;


-- avg price of the product

SELECT round(avg(price),2) as avg_price
FROM products;

-- find min and max price of a product

SELECT min(price) as min_price, max(price) as max_price from products;

SELECT
    count(*) as product_count,
    max(price) as max_price,
    min(price) as min_price,
    sum(price) as total_price,
    round(avg(price), 2) as avg_price
FROM products;

