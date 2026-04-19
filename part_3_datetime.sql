-- ============================================
-- Section C: Date & Time Functions
-- Name: Emman
-- Date: 2026-04-19
-- ============================================
-- Q1: Extract birth year, month, and day

set search_path to nairobi_academy;

SELECT 
    first_name,
    EXTRACT(YEAR FROM date_of_birth) AS birth_year,
    EXTRACT(MONTH FROM date_of_birth) AS birth_month,
    EXTRACT(DAY FROM date_of_birth) AS birth_day
FROM students;

-- Q2: Show full name, DOB, and age in years

SELECT 
    CONCAT(first_name, ' ', last_name) AS full_name,
    date_of_birth,
    EXTRACT(YEAR FROM AGE(date_of_birth))::INT AS age_in_years
FROM students
ORDER BY age_in_years DESC;


-- Q3: Format exam date with day name, ordinal day, month name, year

SELECT 
    exam_date,
    TO_CHAR(exam_date, 'Day, DDth Month YYYY') AS formatted_date
FROM exam_results;


