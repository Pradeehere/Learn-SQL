-- This is why insert, update, and deleting the data are called Data Manipulation Language


-- inserting into the table------------------------------------------

insert into customers
(first_name, last_name, email, phone, city, country)
values(
    'Pradeep', 'S', 'pradeepradee2446@gmail.com', '7892147349', 'Bangalore', 'India'
);

SELECT * FROM customers;


INSERT INTO categories(
    category_name, description
) 
VALUES(
    'nigga', 'hello world'
);

SELECT * FROM categories;

delete FROM categories where category_id =7;

-- Updating the table ----------------------------------------------

SELECT * FROM products;

UPDATE products SET stock_quantity = 50 WHERE product_name = 'Wireless Mouse';

-- set all prods activity to zero (without where clause, everything will be updated)
UPDATE products SET is_active = False;



-- increase the stock price by 100$

UPDATE products SET price = price + 100 ;

-- Delete queries -------------------------------------------------

--delete the 'tech' departmemt from the table
delete from departments where department_id = 4;

-- check if all the items are deleted from the orders -> order_id

SELECT * FROM order_items;

SELECT * FROM orders;


