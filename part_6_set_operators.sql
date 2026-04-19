-- ============================================
-- Section F: SET Operators
-- Name: Emman
-- Date: 2026-04-19
-- ============================================
-- Q1: UNION of unique cities from both tables

SELECT city FROM nairobi_academy.students
UNION
SELECT city FROM city_hospital.patients
ORDER BY city;

-- Q2: Combine names with source label

SELECT 
    first_name AS name,
    'Student' AS source
FROM nairobi_academy.students
UNION ALL
SELECT 
    full_name AS name,
    'Patient' AS source
FROM city_hospital.patients;

-- Q3: Cities common to both students and patients

SELECT city FROM nairobi_academy.students
INTERSECT
SELECT city FROM city_hospital.patients;

-- Q4: Combine all three name lists with source labels

SELECT 
    CONCAT(first_name, ' ', last_name) AS name,
    'Student' AS source
FROM nairobi_academy.students

UNION ALL

SELECT 
    full_name AS name,
    'Patient' AS source
FROM city_hospital.patients

UNION ALL

SELECT 
    full_name AS name,
    'Doctor' AS source
FROM city_hospital.doctors

ORDER BY source, name;

