CREATE TABLE employees(
    employee_id serial primary key, 
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null UNIQUE,
    bio text,
    phone int,
    job_title varchar(100),
    salary int not null check(salary > 0),
    hire_date timestamp,
    is_active boolean not null default TRUE,
    emp_status varchar not null default 'active'
        check( emp_status in ( 'active', 'terminated', 'inactive')),  -- this is a enum like where the user must enter one of the strings
    created_at timestamp not null default now(),
    department_id int references departments(department_id), -- this is how you define a foreign key constraint
    manager_id int references employees(employee_id) -- this is a self referential foreign key


);  


INSERT INTO employees(first_name, last_name, email, department_id, job_title, salary, manager_id, hire_date) VALUES
    ('Priya',  'Nair',      'priya.nair@techbazaar.com',      1, 'Sales Representative', 62000.00, null, '2020-06-15'),
    ('Fake',   'Robert',    'robert.chen@techbazaar.com',     1, 'Rep',                  50000.00, 1,    '2024-01-01'),
    ('Marcus', 'Webb',      'marcus.webb@techbazaar.com',     1, 'Sales Representative', 58000.00, 1,    '2021-09-01'),
    ('Elena',  'Garcia',    'elena.garcia@techbazaar.com',    1, 'Senior Sales Rep',     68000.00, 1,    '2019-11-20'),
    ('James',  'Okafor',    'james.okafor@techbazaar.com',    2, 'Support Lead',         72000.00, NULL, '2018-05-10'),
    ('Lily',   'Zhang',     'lily.zhang@techbazaar.com',      2, 'Support Agent',        48000.00, 5,    '2022-02-14'),
    ('Diego',  'Fernandez', 'diego.fernandez@techbazaar.com', 2, 'Support Agent',        46000.00, 5,    '2023-01-09'),
    ('Sara',   'Osei',      'sara.osei@techbazaar.com',       3, 'Warehouse Lead',       55000.00, NULL, '2020-08-23');




UPDATE employees SET manager_id = 1 WHERE first_name ='Priya';


SELECT * FROM employees;


alter table employees
add column hr_note VARCHAR(100) not null default 'NA';


alter TABLE employees
drop column hr_note;

update employees
set first_name = 'Pradeep'
WHERE emp_id = 2;


update employees
set emp_status = 'inactive' WHERE emp_id=4;


create table employees(
    employee_id serial primary key, 
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null UNIQUE,
    
);

