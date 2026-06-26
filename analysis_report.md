## Enrollments for course 'Intro to Python'
result: 5

student_name,student_email,completion_percentage
Emily Watson,emily.watson@student.edutrack.com,85
Klaus Weber,klaus.weber@student.edutrack.com,92
Marco Rossi,marco.rossi@student.edutrack.com,88
James Miller,james.miller@test.com,30
Priya Sharma,priya.sharma@student.edutrack.com,55



## Enrollments where completion_percentage is less than 10
result: 5

id,student_id,student_name,student_email,course_id,course_title,category,enrollment_date,completion_percentage,passed,monthly_fee_paid,instructor
5,3,Lucia Fernandes,lucia.fernandes@student.edutrack.com,2,Web Design Basics,Design,2024-06-20,5,false,39.99,Carlos Vega
6,3,Lucia Fernandes,lucia.fernandes@student.edutrack.com,4,Digital Marketing 101,Marketing,2024-07-01,3,false,29.99,Lucia Prades
10,5,Yuki Nakamura,yuki.nakamura@student.edutrack.com,6,UI/UX Fundamentals,Design,2024-10-11,0,false,44.99,null
11,6,Pierre Dubois,pierre.dubois@student.edutrack.com,6,UI/UX Fundamentals,Design,2024-11-05,0,false,44.99,null
18,3,Lucia Fernandes,lucia.fernandes@student.edutrack.com,5,Advanced Python,Programming,2025-04-01,0,false,69.99,Carlos Vega

## Enrollments where instructor field is NULL
result: 2

id,student_id,student_name,student_email,course_id,course_title,category,enrollment_date,completion_percentage,passed,monthly_fee_paid,instructor
10,5,Yuki Nakamura,yuki.nakamura@student.edutrack.com,6,UI/UX Fundamentals,Design,2024-10-11,0,false,44.99,null
11,6,Pierre Dubois,pierre.dubois@student.edutrack.com,6,UI/UX Fundamentals,Design,2024-11-05,0,false,44.99,null

## 5 students with highest completion_percentage who have not yet passed
result: 5

id,student_id,student_name,student_email,course_id,course_title,category,enrollment_date,completion_percentage,passed,monthly_fee_paid,instructor
18,3,Lucia Fernandes,lucia.fernandes@student.edutrack.com,5,Advanced Python,Programming,2025-04-01,0,false,69.99,Carlos Vega
10,5,Yuki Nakamura,yuki.nakamura@student.edutrack.com,6,UI/UX Fundamentals,Design,2024-10-11,0,false,44.99,null
11,6,Pierre Dubois,pierre.dubois@student.edutrack.com,6,UI/UX Fundamentals,Design,2024-11-05,0,false,44.99,null
6,3,Lucia Fernandes,lucia.fernandes@student.edutrack.com,4,Digital Marketing 101,Marketing,2024-07-01,3,false,29.99,Lucia Prades
5,3,Lucia Fernandes,lucia.fernandes@student.edutrack.com,2,Web Design Basics,Design,2024-06-20,5,false,39.99,Carlos Vega

## Enrollments in last year, ordered by enrollment_date descending
Success. No rows returned

## INSERT missing enrollment record provided
Success. No rows returned

## UPDATE enrollments where instructor is NULL - assign the default value to 'Pending assignment'
Success. No rows returned

## DELETE enrollments tied to the imported test accounts (@test.com)- confirm affected row with a SELECT first
13,8,James Miller,james.miller@test.com,1, Intro to Python,Programming,2024-05-22, 30, FALSE, 49.99,Marta López
14,9,Alex Chen,alex.chen@test.com,2,Web Design Basics,Design,2024-06-30,10,FALSE,39.99,Carlos Vega

Success. No rows returned

## Count the number of enrollments grouped by category
category
16

## Calculate the average completion_percentage grouped by course_title, ordered from lowest to highest
course_title,avg_completion_percentage
UI/UX Fundamentals,0.00000000000000000000
Web Design Basics,32.5000000000000000
Digital Marketing 101,36.5000000000000000
Advanced Python,45.0000000000000000
Data Analysis with SQL,47.6666666666666667
Intro to Python,80.0000000000000000

## Show only courses with 3 enrollments (use HAVING)
course_title,enrollment_count
Data Analysis with SQL,3
Advanced Python,3

## Calculate total revenue (SUM of monthly_fee_paid) grouped by category, ordered from highest to lowest
category,total_revenue
Programming,409.93
Data,179.97
Design,169.96
Marketing,59.98
