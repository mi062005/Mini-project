CREATE DATABASE
online_learning_db;
USE online_learning_db;

CREATE TABLE learners (
learner_db INT PRIMARY KEY,
full_name VARCHAR (100),
country VARCHAR (50)
);

CREATE TABLE courses (
course_id INT PRIMARY KEY,
course_name VARCHAR (100),
category VARCHAR (50),
unit_price DECIMAL (10,2)
);

CREATE TABLE purchases (
purchase_id INT PRIMARY KEY,
learner_id INT,
course_id INT,
quantity INT,
purchase_date DATE,
FOREIGN KEY  (learner_id)
REFERENCES learners(learner_id),
FOREIGN KEY (course_id)
REFERENCES courses (course_id)
);

DROP TABLE IF EXISTS purchases;

DESCRIBE learners;
DESCRIBE courses;
SELECT DATABASE();
SHOW CREATE TABLE learners;
SHOW CREATE TABLE courses;

DROP TABLE IF EXISTS purchases;

CREATE TABLE purchases (
purchase_id INT PRIMARY KEY,
learner_id INT,
course_id INT,
quantity INT,
purchase_data DATE,
FOREIGN KEY (learner_id)
REFERENCES learners(learner_id),
FOREIGN KEY (course_id)
REFERENCES courses(course_id)
);

ALTER TABLE purchases
RENAME COLUMN purchase_data TO purchase_date;
DROP DATABASE IF EXISTS
online_learning_db;

CREATE DATABASE
online_learning_db;

USE online_learning_db;

CREATE TABLE learners (
learner_id INT PRIMARY KEY,
full_name VARCHAR (100),
country VARCHAR (50)
) ENGINE=INNODB;

CREATE TABLE courses (
course_id INT PRIMARY KEY,
course_name VARCHAR(100),
category VARCHAR(50),
unit_price DECIMAL(10,2)
)ENGINE=INNODB;

CREATE TABLE purchases (
purchase_id INT PRIMARY KEY,
learner_id INT,
course_id INT,
quantity INT,
purchase_date DATE,
FOREIGN KEY (learner_id)
REFERENCES learners(learner_id),
FOREIGN KEY (course_id)
REFERENCES courses (course_id)
)ENGINE=INNODB;

INSERT INTO learners (learner_id, full_name, country)
VALUES
(1, 'Arun Kumar', 'India'),
(2, 'Priya Sharma', 'India'),
(3, 'John Smith', 'USA'),
(4, 'Meena Devi', 'India'),
(5, 'David Lee', 'Singapore');

INSERT INTO courses (course_id, course_name, category, unit_price)
VALUES
(101, 'Excel for Data Analysis', 'Data Analytics', 1500.00),
(102, 'Power BI Fundamentals', 'Data Visualization', 2000.00),
(103, 'SQL for Beginners', 'Database', 1800.00),
(104, 'Python Programming', 'Programming', 2500.00),
(105, 'Machine Learning Basics', 'AI', 3000.00);

INSERT INTO purchases (purchase_id, learner_id, course_id, quantity, purchase_date)
VALUES
(1, 1, 101, 1, '2026-08-01'),
(2, 1, 102, 2, '2026-08-03'),
(3, 2, 103, 1, '2026-08-05'),
(4, 2, 101, 2, '2026-08-07'),
(5, 3, 104, 1, '2026-08-10'),
(6, 4, 102, 1, '2026-08-12'),
(7, 4, 103, 3, '2026-08-15'),
(8, 5, 101, 1, '2026-08-18');


SELECT
    learners.full_name,
    courses.course_name,
    courses.category,
    purchases.quantity,
    ROUND(purchases.quantity * courses.unit_price, 2) AS total_amount,
    purchases.purchase_date
FROM purchases
INNER JOIN learners
    ON purchases.learner_id = learners.learner_id
INNER JOIN courses
    ON purchases.course_id = courses.course_id;
    
    SELECT
    learners.full_name,
    courses.course_name,
    courses.category,
    purchases.quantity,
    ROUND(purchases.quantity * courses.unit_price, 2) AS total_amount,
    purchases.purchase_date
FROM learners
LEFT JOIN purchases
    ON learners.learner_id = purchases.learner_id
LEFT JOIN courses
    ON purchases.course_id = courses.course_id;
    
    
    SELECT
    courses.course_name,
    courses.category,
    learners.full_name,
    purchases.quantity,
    ROUND(purchases.quantity * courses.unit_price, 2) AS total_amount,
    purchases.purchase_date
FROM courses
RIGHT JOIN purchases
    ON courses.course_id = purchases.course_id
LEFT JOIN learners
    ON purchases.learner_id = learners.learner_id;
    
    SELECT
    learners.full_name,
    learners.country,
    ROUND(SUM(purchases.quantity * courses.unit_price), 2) AS total_spending
FROM learners
INNER JOIN purchases
    ON learners.learner_id = purchases.learner_id
INNER JOIN courses
    ON purchases.course_id = courses.course_id
GROUP BY learners.learner_id, learners.full_name, learners.country
ORDER BY total_spending DESC;

SELECT
    courses.course_name,
    SUM(purchases.quantity) AS total_quantity_sold
FROM courses
INNER JOIN purchases
    ON courses.course_id = purchases.course_id
GROUP BY courses.course_id, courses.course_name
ORDER BY total_quantity_sold DESC
LIMIT 3;

SELECT
    courses.category,
    ROUND(SUM(purchases.quantity * courses.unit_price), 2) AS total_revenue,
    COUNT(DISTINCT purchases.learner_id) AS unique_learners
FROM courses
INNER JOIN purchases
    ON courses.course_id = purchases.course_id
GROUP BY courses.category
ORDER BY total_revenue DESC;

SELECT
    learners.full_name,
    COUNT(DISTINCT courses.category) AS category_count
FROM learners
INNER JOIN purchases
    ON learners.learner_id = purchases.learner_id
INNER JOIN courses
    ON purchases.course_id = courses.course_id
GROUP BY learners.learner_id, learners.full_name
HAVING COUNT(DISTINCT courses.category) > 1;

SELECT
    courses.course_id,
    courses.course_name,
    courses.category
FROM courses
LEFT JOIN purchases
    ON courses.course_id = purchases.course_id
WHERE purchases.purchase_id IS NULL;


OBSERVATION

1. INNER JOIN combines learners, courses, and purchases to show complete purchase details.
2. LEFT JOIN shows all learners, including learners who have no purchases.
3. Aggregate functions like SUM() and COUNT() help analyze spending, revenue, and course sales.
4. GROUP BY, HAVING, ORDER BY, and LIMIT help identify top courses, category performance, and high-spending learners
