-- give me the total num of products in each category

SELECT * FROM products;

SELECT category_id , count(*)
 FROM products
 GROUP BY category_id;

-- give me the total number of active and inactive products in each category

SELECT p.category_id, c.category_name, p.is_active, count(*)
FROM products as p
left join categories as c on p.category_id=c.category_id
GROUP BY p.category_id, p.is_active, c.category_name;


-- Having helps us filter out the aggregaged result
SELECT category_id, count(category_id)
FRom products
GROUP BY category_id
having count(category_id) > 5;


-- Find departments having more than one employee,
-- ! where their combined salary of whole department exceeds 200000 rupees.


SELECT department_id , count(department_id) , sum(salary) 
from employees
where manager_id IS NOT NULL
GROUP BY department_id
HAVING count(department_id) > 1 and sum(salary) > 200000;