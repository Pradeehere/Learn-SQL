-- we use joins to obtain information from a table and also include the necessary info from the other table using joins


-- ! give me all orders and include employee details of employee who processed
-- ! that order and if it is directly coming from customer keep employee
-- ! details empty

-- Question 1: Inner Joins: In inner join, only the rows of customers will be added to the result table when the provided condition is satisfied
SELECT o.status, o.order_id, e.email as "employee email", e.first_name as "employee name"
FROM orders as o 
INNER JOIN employees as e ON o.employee_id = e.employee_id;


-- Question 2: Left join: the entire left table will be included no matter the condition, but the matching cond. from the right table will be included
SELECT o.status, o.order_id, e.email as "employee email", e.first_name as "employee name"
From orders as o  -- Left table
LEFT JOIN employees as e on o.employee_id = e.employee_id; -- Right table will be strict


-- Question 3: Right join:  same as the above question where all the rows from right table will be displayed but the matching rows from the left table will be included
SELECT o.status, o.order_id, e.email as "employee email", e.first_name as "employee name"
From orders as o  -- Left table will be strict
RIGHT JOIN employees as e on o.employee_id = e.employee_id;
-- Null is being displayed in the result table is because, since the right side emp has no orders it cant igmore that so the left side table will show null


-- Question 4: Full outer join: Here both the tables will be included if the condition provided fails, there is no restriction for both the tables
SELECT o.status, o.order_id, e.email as "employee email", e.first_name as "employee name"
From orders as o  -- Left table
FULL OUTER JOIN employees as e on o.employee_id = e.employee_id;


-- Question 5: Cross join: where each row from the left table will be connected to all the rows in the right table
SELECT * 
FROM departments -- From will be always considered as left table
Cross JOIN categories; -- Join will always be considered as right table