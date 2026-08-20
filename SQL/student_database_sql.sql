-- ============================================================
-- STUDENT DATABASE SQL MINI PROJECT
-- Database: PostgreSQL
-- Purpose: SQL practice + Data Analyst style analysis
-- ============================================================

-- ------------------------------------------------------------
-- 1. CLEAN START
-- ------------------------------------------------------------
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS student_db;

-- ------------------------------------------------------------
-- 2. STUDENTS TABLE
-- ------------------------------------------------------------
CREATE TABLE student_db (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

INSERT INTO student_db (student_id, student_name, email, city, signup_date)
VALUES
(1, 'Raju', 'raju@email.com', 'Bangalore', '2020-10-12'),
(2, 'Ravi', 'ravi@email.com', 'Chennai', '2022-03-15'),
(3, 'Kiran', 'kiran@email.com', 'Hyderabad', '2024-01-03'),
(4, 'Amit', 'amit@email.com', 'Delhi', '2024-01-04'),
(5, 'Suresh', 'suresh@email.com', 'Mumbai', '2024-01-05'),
(6, 'Anil', 'anil@email.com', 'Pune', '2024-01-06'),
(7, 'Vijay', 'vijay@email.com', 'Kolkata', '2024-01-07'),
(8, 'Rahul', 'rahul@email.com', 'Jaipur', '2024-01-08'),
(9, 'Arjun', 'arjun@email.com', 'Ahmedabad', '2024-01-09'),
(10, 'Manoj', 'manoj@email.com', 'Lucknow', '2024-01-10'),
(11, 'Deepak', 'deepak@email.com', 'Chennai', '2024-01-11'),
(12, 'Varun', 'varun@email.com', 'Indore', '2024-01-12'),
(13, 'Naveen', 'naveen@email.com', 'Nagpur', '2024-01-13'),
(14, 'Ramesh', 'ramesh@email.com', 'Patna', '2024-01-14'),
(15, 'Sunil', 'sunil@email.com', 'Chandigarh', '2024-01-15'),
(16, 'Harish', 'harish@email.com', 'Surat', '2024-01-16'),
(17, 'Mahesh', 'mahesh@email.com', 'Bangalore', '2024-01-17'),
(18, 'Gopal', 'gopal@email.com', 'Madurai', '2024-01-18'),
(19, 'Naresh', 'naresh@email.com', 'Vizag', '2024-01-19'),
(20, 'Praveen', 'praveen@email.com', 'Bangalore', '2024-01-20'),
(21, 'Karthik', 'karthik@email.com', 'Delhi', '2024-01-21'),
(22, 'Santosh', 'santosh@email.com', 'Raipur', '2024-01-22'),
(23, 'Ajay', 'ajay@email.com', 'Ranchi', '2024-01-23'),
(24, 'Dinesh', 'dinesh@email.com', 'Noida', '2024-01-24'),
(25, 'Tarun', 'tarun@email.com', 'Gurgaon', '2024-01-25'),
(26, 'Lokesh', 'lokesh@email.com', 'Agra', '2024-01-26'),
(27, 'Pawan', 'pawan@email.com', 'Kanpur', '2024-01-27'),
(28, 'Rohit', 'rohit@email.com', 'Dehradun', '2024-01-28'),
(29, 'Sachin', 'sachin@email.com', 'Shimla', '2024-01-29'),
(30, 'Tejas', 'tejas@email.com', 'Kolkata', '2024-01-30');

-- ------------------------------------------------------------
-- 3. COURSES TABLE
-- ------------------------------------------------------------
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    category VARCHAR(50),
    price INT CHECK (price >= 0)
);

INSERT INTO courses (course_id, course_name, category, price)
VALUES
(1, 'SQL Basics', 'Database', 1000),
(2, 'Python', 'Programming', 1500),
(3, 'Java', 'Programming', NULL),
(4, 'SQL Basics', 'Database', 1200),
(5, 'Excel', 'Analytics', 800),
(6, 'Power BI', 'Analytics', 2000),
(7, 'Python', 'Programming', 1600),
(8, 'Tableau', 'Analytics', NULL),
(9, 'C++', 'Programming', 1400),
(10, 'Java', 'Programming', 1700),
(11, 'SQL Basics', 'Database', NULL),
(12, 'Excel', 'Analytics', 900),
(13, 'Power BI', 'Analytics', 2100),
(14, 'Python', 'Programming', NULL),
(15, 'JavaScript', 'Web', 1800),
(16, 'HTML', 'Web', 500),
(17, 'CSS', 'Web', NULL),
(18, 'React', 'Web', 2200),
(19, 'Node.js', 'Web', 2000),
(20, 'SQL Basics', 'Database', 1100),
(21, 'Excel', 'Analytics', NULL),
(22, 'Tableau', 'Analytics', 1900),
(23, 'Python', 'Programming', 1550),
(24, 'Java', 'Programming', NULL),
(25, 'C++', 'Programming', 1300),
(26, 'Power BI', 'Analytics', NULL),
(27, 'React', 'Web', 2300),
(28, 'Node.js', 'Web', NULL),
(29, 'HTML', 'Web', 600),
(30, 'CSS', 'Web', 700);

-- ------------------------------------------------------------
-- 4. ENROLLMENTS TABLE
-- ------------------------------------------------------------
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE,
    completion_status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES student_db(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO enrollments
(enrollment_id, student_id, course_id, enroll_date, completion_status)
VALUES
(1, 1, 1, '2024-02-01', 'Completed'),
(2, 2, 2, '2024-02-02', 'Ongoing'),
(3, 3, 3, '2024-02-03', 'Completed'),
(4, 4, 4, '2024-02-04', NULL),
(5, 5, 5, '2024-02-05', 'Dropped'),
(6, 6, 6, '2024-02-06', 'Completed'),
(7, 7, 7, '2024-02-07', 'Ongoing'),
(8, 8, 8, '2024-02-08', NULL),
(9, 9, 9, '2024-02-09', 'Completed'),
(10, 10, 10, '2024-02-10', 'Ongoing'),
(11, 11, 11, '2024-02-11', 'Completed'),
(12, 12, 12, '2024-02-12', NULL),
(13, 13, 13, '2024-02-13', 'Dropped'),
(14, 14, 14, '2024-02-14', 'Completed'),
(15, 15, 15, '2024-02-15', 'Ongoing'),
(16, 16, 16, '2024-02-16', NULL),
(17, 17, 17, '2024-02-17', 'Completed'),
(18, 18, 18, '2024-02-18', 'Dropped'),
(19, 19, 19, '2024-02-19', 'Ongoing'),
(20, 20, 20, '2024-02-20', 'Completed'),
(21, 21, 21, '2024-02-21', NULL),
(22, 22, 22, '2024-02-22', 'Completed'),
(23, 23, 23, '2024-02-23', 'Ongoing'),
(24, 24, 24, '2024-02-24', 'Dropped'),
(25, 25, 25, '2024-02-25', NULL),
(26, 26, 26, '2024-02-26', 'Completed'),
(27, 27, 27, '2024-02-27', 'Ongoing'),
(28, 28, 28, '2024-02-28', NULL),
(29, 29, 29, '2024-02-29', 'Completed'),
(30, 30, 30, '2024-03-01', 'Ongoing');

-- ------------------------------------------------------------
-- 5. PAYMENT TABLE
-- ------------------------------------------------------------
CREATE TABLE payment (
    payment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    amount INT CHECK (amount >= 0),
    payment_date DATE,
    payment_mode VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES student_db(student_id)
);

INSERT INTO payment
(payment_id, student_id, amount, payment_date, payment_mode)
VALUES
(1, 1, 1000, '2024-03-01', 'UPI'),
(2, 2, 1500, '2024-03-02', 'Card'),
(3, 3, 1200, '2024-03-03', 'Cash'),
(4, 4, 1300, '2024-03-04', 'UPI'),
(5, 5, 800, '2024-03-05', 'Card'),
(6, 6, 2000, '2024-03-06', 'UPI'),
(7, 7, 1600, '2024-03-07', 'Cash'),
(8, 8, NULL, '2024-03-08', 'UPI'),
(9, 9, 1400, '2024-03-09', 'Card'),
(10, 10, 1700, '2024-03-10', 'UPI'),
(11, 11, 1000, '2024-03-11', 'Cash'),
(12, 12, 900, '2024-03-12', 'Card'),
(13, 13, 2100, '2024-03-13', 'UPI'),
(14, 14, NULL, '2024-03-14', 'Cash'),
(15, 15, 1800, '2024-03-15', 'Card'),
(16, 16, 500, '2024-03-16', 'UPI'),
(17, 17, 700, '2024-03-17', 'Cash'),
(18, 18, 2200, '2024-03-18', 'Card'),
(19, 19, 2000, '2024-03-19', 'UPI'),
(20, 20, 1100, '2024-03-20', 'Cash'),
(21, 21, NULL, '2024-03-21', 'UPI'),
(22, 22, 1900, '2024-03-22', 'Card'),
(23, 23, 1550, '2024-03-23', 'Cash'),
(24, 24, NULL, '2024-03-24', 'UPI'),
(25, 25, 1300, '2024-03-25', 'Card'),
(26, 26, 2100, '2024-03-26', 'UPI'),
(27, 27, 2300, '2024-03-27', 'Cash'),
(28, 28, NULL, '2024-03-28', 'UPI'),
(29, 29, 600, '2024-03-29', 'Card'),
(30, 30, 700, '2024-03-30', 'Cash');


-- ============================================================
-- 6. SELECT, WHERE & ORDER BY
-- ============================================================

-- 01. Retrieve all students from Bangalore.
SELECT *
FROM student_db
WHERE city = 'Bangalore';

-- 02. List courses with price greater than 2,000.
SELECT *
FROM courses
WHERE price > 2000;

-- 03. Display students sorted by signup date.
SELECT *
FROM student_db
ORDER BY signup_date;

-- 04. Find enrollments where completion status is NULL.
SELECT *
FROM enrollments
WHERE completion_status IS NULL;

-- 05. Get students whose name starts with 'A'.
SELECT student_name
FROM student_db
WHERE student_name LIKE 'A%';


-- ============================================================
-- 7. GROUP BY & HAVING
-- ============================================================

-- 01. Count students per city.
SELECT city, COUNT(*) AS total_students
FROM student_db
GROUP BY city
ORDER BY total_students DESC;

-- 02. Find total enrollments per course.
SELECT c.course_id, c.course_name, COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_enrollments DESC;

-- 03. Get average course price by category.
SELECT category, AVG(price) AS avg_price
FROM courses
GROUP BY category;

-- 04. Find cities with more than 2 students.
SELECT city, COUNT(*) AS total_students
FROM student_db
GROUP BY city
HAVING COUNT(*) > 2;

-- 05. Count completed vs not-completed enrollments.
SELECT
    CASE
        WHEN completion_status = 'Completed' THEN 'Completed'
        ELSE 'Not Completed'
    END AS status,
    COUNT(*) AS total
FROM enrollments
GROUP BY status;


-- ============================================================
-- 8. AGGREGATE FUNCTIONS
-- ============================================================

-- 01. Total revenue from payments.
SELECT SUM(amount) AS total_revenue
FROM payment;

-- 02. Average payment amount.
SELECT AVG(amount) AS avg_payment
FROM payment;

-- 03. Minimum and maximum course price.
SELECT
    MIN(price) AS min_price,
    MAX(price) AS max_price
FROM courses;

-- 04. Count students with NULL emails.
SELECT COUNT(*) AS null_emails
FROM student_db
WHERE email IS NULL;

-- 05. Sum of payments by payment mode.
SELECT payment_mode, SUM(amount) AS total_payment
FROM payment
GROUP BY payment_mode
ORDER BY total_payment DESC;

-- 06. Count non-NULL payments.
SELECT COUNT(amount) AS successful_payment_records
FROM payment;


-- ============================================================
-- 9. JOINS
-- ============================================================

-- 01. INNER JOIN: students and enrollments.
SELECT s.student_name, e.enroll_date, e.completion_status
FROM student_db s
INNER JOIN enrollments e
    ON s.student_id = e.student_id;

-- 02. LEFT JOIN: students with payments.
SELECT s.student_name, p.amount, p.payment_mode
FROM student_db s
LEFT JOIN payment p
    ON s.student_id = p.student_id;

-- 03. RIGHT JOIN: enrollments with courses.
SELECT e.enrollment_id, c.course_name, e.completion_status
FROM enrollments e
RIGHT JOIN courses c
    ON e.course_id = c.course_id;

-- 04. FULL JOIN: students and payments.
SELECT s.student_name, p.amount, p.payment_mode
FROM student_db s
FULL JOIN payment p
    ON s.student_id = p.student_id;

-- 05. Find students who never made payments.
SELECT s.student_name
FROM student_db s
LEFT JOIN payment p
    ON s.student_id = p.student_id
WHERE p.payment_id IS NULL;


-- ============================================================
-- 10. FILTERING & SORTING
-- ============================================================

-- 01. Top 5 highest payments.
SELECT s.student_name, p.amount
FROM student_db s
JOIN payment p
    ON s.student_id = p.student_id
WHERE p.amount IS NOT NULL
ORDER BY p.amount DESC
LIMIT 5;

-- 02. Students enrolled after February 2024.
SELECT *
FROM enrollments
WHERE enroll_date > '2024-02-29';

-- 03. Courses sorted by price descending.
SELECT *
FROM courses
ORDER BY price DESC NULLS LAST;

-- 04. Students from Delhi or Mumbai.
SELECT *
FROM student_db
WHERE city IN ('Delhi', 'Mumbai');

-- 05. Payments between two dates.
SELECT *
FROM payment
WHERE payment_date BETWEEN '2024-03-18' AND '2024-03-25';


-- ============================================================
-- 11. SUBQUERIES
-- ============================================================

-- 01. Students who paid above average amount.
SELECT student_id, amount
FROM payment
WHERE amount > (
    SELECT AVG(amount)
    FROM payment
);

-- 02. Courses with price above average price.
SELECT *
FROM courses
WHERE price > (
    SELECT AVG(price)
    FROM courses
);

-- 03. Students enrolled in the most expensive priced course.
SELECT s.student_name
FROM student_db s
JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.course_id = (
    SELECT course_id
    FROM courses
    WHERE price = (SELECT MAX(price) FROM courses)
);

-- 04. Find student(s) with maximum payment.
SELECT student_id, amount
FROM payment
WHERE amount = (
    SELECT MAX(amount)
    FROM payment
);

-- 05. Students who never enrolled.
SELECT s.student_name
FROM student_db s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 06. Students who made at least one payment using EXISTS.
SELECT s.student_id, s.student_name
FROM student_db s
WHERE EXISTS (
    SELECT 1
    FROM payment p
    WHERE p.student_id = s.student_id
);


-- ============================================================
-- 12. STRING & DATE FUNCTIONS
-- ============================================================

-- 01. Convert student names to uppercase.
SELECT UPPER(student_name) AS student_name_upper
FROM student_db;

-- 02. Extract year from signup date.
SELECT student_name,
       EXTRACT(YEAR FROM signup_date) AS signup_year
FROM student_db;

-- 03. Find length of course names.
SELECT course_name,
       LENGTH(course_name) AS name_length
FROM courses;

-- 04. Concatenate student name and city.
SELECT CONCAT(student_name, ' - ', city) AS student_details
FROM student_db;

-- 05. Calculate days since enrollment.
SELECT enrollment_id,
       CURRENT_DATE - enroll_date AS days_passed
FROM enrollments;

-- 06. Extract month from payment date.
SELECT payment_id,
       EXTRACT(MONTH FROM payment_date) AS payment_month
FROM payment;


-- ============================================================
-- 13. CASE STATEMENTS & NULL HANDLING
-- ============================================================

-- 01. Categorize courses using realistic price ranges.
SELECT course_name,
       price,
       CASE
           WHEN price > 1800 THEN 'Expensive'
           WHEN price BETWEEN 1000 AND 1800 THEN 'Moderate'
           ELSE 'Cheap'
       END AS price_category
FROM courses;

-- 02. Label students based on completion status.
SELECT student_id,
       CASE
           WHEN completion_status = 'Completed' THEN 'Active'
           WHEN completion_status = 'Dropped' THEN 'Inactive'
           WHEN completion_status = 'Ongoing' THEN 'Ongoing'
           ELSE 'Status Not Available'
       END AS status
FROM enrollments;

-- 03. Payment category using realistic ranges.
SELECT amount,
       CASE
           WHEN amount > 1800 THEN 'High'
           WHEN amount BETWEEN 1000 AND 1800 THEN 'Medium'
           ELSE 'Low'
       END AS payment_category
FROM payment;

-- 04. Replace NULL emails with 'Not Provided'.
SELECT student_name,
       COALESCE(email, 'Not Provided') AS email
FROM student_db;

-- 05. Show course difficulty based on category.
SELECT course_name,
       category,
       CASE
           WHEN category = 'Programming' THEN 'Hard'
           WHEN category = 'Analytics' THEN 'Medium'
           ELSE 'Easy'
       END AS difficulty
FROM courses;

-- 06. Show NULL payment amounts as 0 for reporting.
SELECT payment_id,
       COALESCE(amount, 0) AS payment_amount
FROM payment;


-- ============================================================
-- 14. CTEs (COMMON TABLE EXPRESSIONS)
-- ============================================================

-- 01. CTE to find top 3 paying students.
WITH top_students AS (
    SELECT student_id,
           SUM(amount) AS total_payment
    FROM payment
    GROUP BY student_id
)
SELECT s.student_name,
       t.total_payment
FROM top_students t
JOIN student_db s
    ON s.student_id = t.student_id
ORDER BY t.total_payment DESC
LIMIT 3;

-- 02. CTE for course-wise enrollments.
WITH course_count AS (
    SELECT course_id,
           COUNT(*) AS total_enrollments
    FROM enrollments
    GROUP BY course_id
)
SELECT c.course_name,
       cc.total_enrollments
FROM course_count cc
JOIN courses c
    ON c.course_id = cc.course_id
ORDER BY cc.total_enrollments DESC;

-- 03. CTE to calculate average payment per city.
WITH city_payments AS (
    SELECT s.city,
           AVG(p.amount) AS avg_payment
    FROM student_db s
    JOIN payment p
        ON s.student_id = p.student_id
    GROUP BY s.city
)
SELECT *
FROM city_payments
ORDER BY avg_payment DESC;

-- 04. Find duplicate cities using CTE.
WITH city_count AS (
    SELECT city,
           COUNT(*) AS total_students
    FROM student_db
    GROUP BY city
)
SELECT *
FROM city_count
WHERE total_students > 1;

-- 05. Rank students by total payments using a CTE.
WITH ranked AS (
    SELECT student_id,
           SUM(amount) AS total_payment,
           RANK() OVER (ORDER BY SUM(amount) DESC) AS payment_rank
    FROM payment
    GROUP BY student_id
)
SELECT r.payment_rank,
       s.student_name,
       r.total_payment
FROM ranked r
JOIN student_db s
    ON s.student_id = r.student_id
ORDER BY r.payment_rank;


-- ============================================================
-- 15. WINDOW FUNCTIONS
-- ============================================================

-- 01. ROW_NUMBER: rank each payment from highest to lowest.
SELECT payment_id,
       student_id,
       amount,
       ROW_NUMBER() OVER (ORDER BY amount DESC NULLS LAST) AS row_num
FROM payment;

-- 02. RANK: rank payments with ties receiving the same rank.
SELECT payment_id,
       student_id,
       amount,
       RANK() OVER (ORDER BY amount DESC NULLS LAST) AS payment_rank
FROM payment;

-- 03. DENSE_RANK: rank payments without gaps after ties.
SELECT payment_id,
       student_id,
       amount,
       DENSE_RANK() OVER (ORDER BY amount DESC NULLS LAST) AS dense_rank
FROM payment;

-- 04. Running total of payments.
SELECT payment_date,
       payment_id,
       amount,
       SUM(COALESCE(amount, 0)) OVER (
           ORDER BY payment_date, payment_id
       ) AS running_total
FROM payment;

-- 05. Average payment by payment mode for every payment row.
SELECT payment_id,
       payment_mode,
       amount,
       ROUND(
           AVG(amount) OVER (PARTITION BY payment_mode), 2
       ) AS mode_average
FROM payment;

-- 06. LAG: compare current payment with previous payment.
SELECT payment_id,
       payment_date,
       amount,
       LAG(amount) OVER (
           ORDER BY payment_date, payment_id
       ) AS previous_payment
FROM payment;

-- 07. LEAD: compare current payment with next payment.
SELECT payment_id,
       payment_date,
       amount,
       LEAD(amount) OVER (
           ORDER BY payment_date, payment_id
       ) AS next_payment
FROM payment;

-- 08. Difference between current and previous payment.
SELECT payment_id,
       payment_date,
       amount,
       amount - LAG(amount) OVER (
           ORDER BY payment_date, payment_id
       ) AS difference_from_previous
FROM payment;

-- 09. Rank students by total payment.
SELECT
    s.student_name,
    SUM(p.amount) AS total_payment,
    DENSE_RANK() OVER (
        ORDER BY SUM(p.amount) DESC
    ) AS payment_rank
FROM student_db s
JOIN payment p
    ON s.student_id = p.student_id
GROUP BY s.student_id, s.student_name
ORDER BY payment_rank;


-- ============================================================
-- 16. SET OPERATIONS
-- ============================================================

-- 01. UNION: students from Bangalore and Delhi.
SELECT student_name
FROM student_db
WHERE city = 'Bangalore'
UNION
SELECT student_name
FROM student_db
WHERE city = 'Delhi';

-- 02. INTERSECT: students who enrolled and paid.
SELECT student_id
FROM enrollments
INTERSECT
SELECT student_id
FROM payment;

-- 03. EXCEPT: students who signed up but never enrolled.
SELECT student_id
FROM student_db
EXCEPT
SELECT student_id
FROM enrollments;

-- 04. UNION ALL: combine student IDs from enrollments and payments.
SELECT student_id
FROM enrollments
UNION ALL
SELECT student_id
FROM payment;

-- 05. INTERSECT: students enrolled in both Web and Analytics courses.
SELECT e.student_id
FROM enrollments e
JOIN courses c
    ON e.course_id = c.course_id
WHERE c.category = 'Web'
INTERSECT
SELECT e.student_id
FROM enrollments e
JOIN courses c
    ON e.course_id = c.course_id
WHERE c.category = 'Analytics';


-- ============================================================
-- 17. BUSINESS / DATA ANALYST QUESTIONS
-- ============================================================

-- 01. Which course has the highest number of enrollments?
SELECT c.course_name,
       COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_enrollments DESC
LIMIT 1;

-- 02. Which city has the highest number of students?
SELECT city,
       COUNT(*) AS total_students
FROM student_db
GROUP BY city
ORDER BY total_students DESC
LIMIT 1;

-- 03. Which payment mode generates the highest revenue?
SELECT payment_mode,
       SUM(amount) AS total_revenue
FROM payment
GROUP BY payment_mode
ORDER BY total_revenue DESC
LIMIT 1;

-- 04. What percentage of enrollments are completed?
SELECT ROUND(
    100.0 * COUNT(*) FILTER (WHERE completion_status = 'Completed')
    / COUNT(*), 2
) AS completion_percentage
FROM enrollments;

-- 05. Which course category has the highest average price?
SELECT category,
       ROUND(AVG(price), 2) AS average_price
FROM courses
GROUP BY category
ORDER BY average_price DESC
LIMIT 1;

-- 06. Find students who have enrolled but made no payment.
SELECT DISTINCT s.student_id,
       s.student_name
FROM student_db s
JOIN enrollments e
    ON s.student_id = e.student_id
LEFT JOIN payment p
    ON s.student_id = p.student_id
WHERE p.payment_id IS NULL;

-- 07. Find students who made payments but never enrolled.
SELECT DISTINCT s.student_id,
       s.student_name
FROM student_db s
JOIN payment p
    ON s.student_id = p.student_id
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 08. Find the most popular course category.
SELECT c.category,
       COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.category
ORDER BY total_enrollments DESC
LIMIT 1;

-- 09. Find the top 5 students by total payment.
SELECT s.student_name,
       SUM(p.amount) AS total_payment
FROM student_db s
JOIN payment p
    ON s.student_id = p.student_id
GROUP BY s.student_id, s.student_name
ORDER BY total_payment DESC
LIMIT 5;

-- 10. Find courses priced above their category average.
SELECT course_name,
       category,
       price
FROM courses c
WHERE price > (
    SELECT AVG(c2.price)
    FROM courses c2
    WHERE c2.category = c.category
)
ORDER BY category, price DESC;


-- ============================================================
-- 18. DATA QUALITY CHECKS
-- ============================================================

-- 01. Check duplicate student IDs.
SELECT student_id, COUNT(*)
FROM student_db
GROUP BY student_id
HAVING COUNT(*) > 1;

-- 02. Check duplicate student emails.
SELECT email, COUNT(*)
FROM student_db
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;

-- 03. Check NULL course prices.
SELECT *
FROM courses
WHERE price IS NULL;

-- 04. Check NULL payment amounts.
SELECT *
FROM payment
WHERE amount IS NULL;

-- 05. Check NULL completion statuses.
SELECT *
FROM enrollments
WHERE completion_status IS NULL;

-- 06. Check enrollment status distribution.
SELECT completion_status,
       COUNT(*) AS total
FROM enrollments
GROUP BY completion_status
ORDER BY total DESC NULLS LAST;


-- ============================================================
-- END OF PROJECT
-- ============================================================
