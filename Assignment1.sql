--  ASSIGNMENT DAY-03


-- ----------------------------------- Q.1 -----------------------------------------
CREATE DATABASE IF NOT EXISTS mern_web_db;


use mern_web_db;

create table departments (
department_id INT primary key auto_increment,
department_name VARCHAR(50) UNIQUE NOT NULL,
location VARCHAR(50) NOT NULL
);


create table users(
id INT Primary key auto_increment,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) unique NOT NULL,
phone VARCHAR(15) UNIQUE,
city VARCHAR(50) NOT NULL,
role ENUM('ADMIN','STAFF') DEFAULT 'STAFF',
is_active BOOLEAN DEFAULT TRUE,
department_id INT,

foreign key (department_id)
references departments(department_id),

created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ---------------------------------- Q.2 -------------------------------------------

insert into departments(department_name, location)
values
('IT' , 'Pune'),
('HR' , 'Mumbai'),
('Finance' , 'Nashik'),
('Marketing' , 'Nagpur'),
('Sales' , 'Kolhapur');


insert into users(first_name, last_name, Email, Phone, City, Role, department_id)
values
('Rahul' , 'Patil' , 'rahul@example.com' , 9000000001 , 'Pune' , 'ADMIN' , 1),
('Priya' , 'Sharma' , 'priya@example.com' , 9000000002 , 'Mumbai' , 'STAFF' , 2),
('Amit' , 'Deshmukh' , 'amit@example.com' , 9000000003 , 'Pune' , 'STAFF' , 1),
('Sneha' , 'Joshi' , 'sneha@example.com' , 9000000004 , 'Nashik' , 'STAFF' , 3),
('Rohan' , 'Shinde' , 'rohan@example.com' , 9000000005 , 'Mumbai' , 'ADMIN' , 2),
('Neha' , 'Pawar' , 'neha@example.com' , 9000000006 , 'Pune' , 'STAFF' , 1),
('Akash' , 'Kadam' , 'akash@example.com' , 9000000007 , 'Nagpur' , 'STAFF' , 4),
('Pooja' , 'Jadhav' , 'pooja@example.com' , 9000000008 , 'Kolhapur' , 'STAFF' , 5),
('Aditya' , 'More' , 'aditya@example.com' , 9000000009 , 'Pune' , 'STAFF' , 1),
('Sakshi' , 'Kulkarni' , 'sakshi@example.com' , 9000000010 , 'Mumbai' , 'ADMIN' , 2);


-- ------------------------------------ Q.3 -------------------------------------------

SELECT * FROM users;

SELECT * FROM departments;


-- ------------------------------------ Q.4 --------------------------------------------

SELECT first_name, last_name , email, phone from users;


-- ------------------------------------ Q.5 --------------------------------------------

SELECT * FROM users
WHERE city = 'Pune';

-- ------------------------------------ Q.6 --------------------------------------------

SELECT * FROM users
WHERE is_active=TRUE and city = 'Pune' and Role='STAFF';

-- ------------------------------------ Q.7 -------------------------------------------

SELECT * FROM users
WHERE city = 'Mumbai' OR city = 'Nashik';

-- EQUIVALENT QUERY

SELECT * FROM users
WHERE city IN('Mumbai' , 'Nashik');

-- ------------------------------------ Q.8 --------------------------------------------

SELECT * FROM users
order by first_name;

-- ------------------------------------ Q.9 --------------------------------------------

SELECT * FROM users
ORDER BY id DESC LIMIT 5;

-- ------------------------------------ Q.10 -------------------------------------------

SELECT u.first_name , u.last_name, u.department_id , d.department_name
from users u
left join departments d 
on u.department_id = d.department_id;

-- ------------------------------------ Q.11 -------------------------------------------

SELECT u.first_name, u.last_name, u.email
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
WHERE d.department_name = 'IT';

-- ------------------------------------ Q.12 -------------------------------------------

SELECT u.first_name, u.last_name, d.location
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
WHERE d.location = 'Mumbai';

-- ------------------------------------ Q.13 --------------------------------------------

SELECT u.first_name, u.last_name, d.department_name
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
WHERE u.role = 'ADMIN';

-- ------------------------------------ Q.14 --------------------------------------------

SELECT u.first_name, u.last_name, u.city, d.department_name
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
WHERE u.city = 'Pune';

-- ------------------------------------ Q.15 --------------------------------------------

SELECT u.*, d.department_name
FROM users u
INNER JOIN departments d
ON u.department_id = d.department_id
ORDER BY d.department_name ASC;
