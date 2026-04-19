-- ============================================
-- Section A: String Functions
-- Name: Emman
-- Date: 2026-04-19
-- ============================================
-- Q1: Display student full name in uppercase and city in lowercase

set search_path to nairobi_academy;

SELECT 
    UPPER(CONCAT(first_name, ' ', last_name)) AS upper_name,
    LOWER(city) AS lower_city
FROM students;

-- Q2: Show first name and length, ordered from longest to shortest

SELECT 
    first_name,
    LENGTH(first_name) AS name_length
FROM students
ORDER BY name_length DESC;


-- Q3: Short version of subject name and full length

SELECT 
    subject_name,
    LEFT(subject_name, 4) AS short_name,
    LENGTH(subject_name) AS full_length
FROM subjects;


-- Q4: Create summary sentence for each student

SELECT 
    CONCAT(first_name, ' ', last_name, ' is in ', class, ' and comes from ', city) AS student_summary
FROM students;
