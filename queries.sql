## Enrollments for course 'Intro to Python'
SELECT student_name, student_email, completion_percentage
FROM enrollments
WHERE course_title = 'Intro to Python';

## Enrollments where completion_percentage is less than 10
SELECT * , completion_percentage
FROM enrollments
WHERE completion_percentage < 10

## Enrollments where instructor field is NULL
SELECT *, instructor
FROM enrollments
WHERE instructor IS NULL

## 5 students with highest completion_percentage who have not yet passed
SELECT *, passed 
FROM enrollments
WHERE passed = false 
ORDER BY completion_percentage ASC LIMIT 5

## Enrollments in last year, ordered by enrollment_date descending
SELECT *
FROM enrollments
WHERE enrollment_date >= CURRENT_DATE - INTERVAL '1 year'
ORDER BY enrollment_date DESC

## INSERT missing enrollment record provided
INSERT INTO enrollments 
    (id,student_id,student_name,student_email,course_id,course_title,category,enrollment_date,
    completion_percentage,passed,monthly_fee_paid,instructor)

VALUES 
    (18,3,'Lucia Fernandes','lucia.fernandes@student.edutrack.com',5,'Advanced Python',
    'Programming','2025-04-01',0,FALSE,69.99,'Carlos Vega');

## UPDATE enrollments where instructor is NULL - assign the default value to 'Pending assignment'
UPDATE enrollments
SET instructor = 'Pending assignment'
WHERE instructor IS NULL 

## DELETE enrollments tied to the imported test accounts (@test.com)- confirm affected row with a SELECT first
SELECT *
FROM enrollments 
WHERE student_email LIKE '%@test.com'

DELETE FROM enrollments
WHERE student_email LIKE '%@test.com'


## Count the number of enrollments grouped by category
SELECT COUNT(*) AS category
FROM enrollments


## Calculate the average completion_percentage grouped by course_title, ordered from lowest to highest
SELECT course_title, AVG(completion_percentage) AS avg_completion_percentage
FROM enrollments
GROUP BY course_title
ORDER BY avg_completion_percentage ASC

## Show only courses with 3 enrollments (use HAVING)
SELECT course_title, COUNT(*) AS enrollment_count
FROM enrollments
GROUP BY course_title
HAVING COUNT (*) = 3

## Calculate total revenue (SUM of monthly_fee_paid) grouped by category, ordered from highest to lowest
SELECT category, SUM(monthly_fee_paid) AS total_revenue
FROM enrollments
GROUP BY category
ORDER BY total_revenue DESC