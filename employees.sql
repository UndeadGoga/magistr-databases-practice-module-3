BEGIN;

CREATE TABLE public.employees (
    id integer PRIMARY KEY,
    first_name varchar(20) NOT NULL,
    last_name varchar(20) NOT NULL,
    hire_date date NOT NULL,
    department varchar(20) NOT NULL,
    CONSTRAINT employees_unique UNIQUE (first_name, last_name)
);

INSERT INTO public.employees (id, first_name, last_name, hire_date, department)
VALUES
    (1, 'Michael', 'Scott', '2003-03-01', 'Sales'),
    (2, 'Dwight', 'Schrute', '2004-02-16', 'Sales'),
    (3, 'Jim', 'Halpert', '2005-04-21', 'Sales'),
    (4, 'Pam', 'Beesly', '2005-05-12', 'Reception'),
    (5, 'Ryan', 'Howard', '2005-06-01', 'Sales'),
    (6, 'Angela', 'Martin', '2005-07-15', 'Accounting'),
    (7, 'Kevin', 'Malone', '2005-08-29', 'Accounting'),
    (8, 'Oscar', 'Martinez', '2005-09-10', 'Accounting'),
    (9, 'Phyllis', 'Vance', '2005-10-01', 'Sales'),
    (10, 'Stanley', 'Hudson', '2005-11-20', 'Sales'),
    (11, 'Toby', 'Flenderson', '2005-12-05', 'HR'),
    (12, 'Meredith', 'Palmer', '2005-01-22', 'Procurement'),
    (13, 'Creed', 'Bratton', '2005-04-18', 'Quality Assurance'),
    (14, 'Darryl', 'Philbin', '2005-06-30', 'Warehouse'),
    (15, 'Kelly', 'Kapoor', '2005-07-20', 'Customer Service'),
    (16, 'Jan', 'Levinson', '2003-08-15', 'Corporate'),
    (17, 'Erin', 'Hannon', '2008-11-10', 'Reception'),
    (18, 'Andy', 'Bernard', '2007-04-02', 'Sales'),
    (19, 'Robert', 'California', '2010-09-15', 'Corporate'),
    (20, 'Gabe', 'Lewis', '2010-01-10', 'Corporate'),
    (21, 'Holly', 'Flax', '2007-12-01', 'HR'),
    (22, 'Phyllis', 'Smith', '2005-10-10', 'Sales'),
    (23, 'Karen', 'Filippelli', '2006-02-21', 'Sales'),
    (24, 'Nellie', 'Bertram', '2012-05-16', 'Sales'),
    (25, 'Luke', 'Cooper', '2013-03-10', 'Sales'),
    (26, 'Rachael', 'Olsen', '2014-04-25', 'Marketing'),
    (27, 'Tom', 'Winston', '2015-06-30', 'Finance'),
    (28, 'Susan', 'Meyer', '2016-01-15', 'HR'),
    (29, 'Jason', 'White', '2017-07-19', 'IT'),
    (30, 'Chloe', 'Kim', '2018-08-28', 'Marketing');

COMMIT;

SELECT id, first_name, last_name, hire_date, department
FROM public.employees
WHERE department = 'Sales'
  AND hire_date >= DATE '2005-01-01'
  AND hire_date < DATE '2006-01-01'
ORDER BY last_name;
