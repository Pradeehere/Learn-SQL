-- only name of the customers who did not place any order

SELECT *
FROM customers as c
LEFT JOIN orders as o ON c.customer_id = o.customer_id
WHERE order_id IS NULL;

-- orders where the payment is not yet done
SELECT * FROM orders as o 
LEFT JOIN payments as p ON p.payment_id = o.order_id
WHERE p.payment_id is NULL;

-- Give information about all orders Include info about order_items, product, customer and category the product belongs to

-- there is order, order_items, product, category table

SELECT 
    o.order_id, o.status, -- order information
    oi.product_id, oi.unit_price, -- order items info
    p.product_id, p.product_name, -- product info
    c.category_name, -- category info
    cus.first_name -- customer info


FROM orders as o
LEFT JOIN order_items as oi on oi.order_id = o.order_id
LEFT JOIN products as p on p.product_id = oi.product_id
LEFT JOIN categories as c on c.category_id = p.category_id
LEFT JOIN customers as cus on cus.customer_id = o.customer_id;


-- info about emp inculuding their manager info
SELECT 
    e.first_name as "Employee First Name", 
    e.last_name as "Employee Last Name",
    man.first_name as "Manager First Name",
    man.last_name as "Manager Last Name"
    
FROM employees as e
left JOIN employees as man on e.employee_id = man.manager_id;
