-- ============================================
-- Section B: Number Functions
-- Name: Emman
-- Date: 2026-04-19
-- ============================================
-- Q1: Show marks with ROUND, CEIL, and FLOOR

set search_path to nairobi_academy;

SELECT 
    result_id,
    marks,
    ROUND(marks::numeric, 1) AS rounded_1dp,
    CEIL(marks::numeric / 10) * 10 AS rounded_up_10,  -- Round UP to nearest 10
    FLOOR(marks::numeric) AS rounded_down
FROM exam_results;


-- Q2: Summary statistics for all exam results

SELECT 
    COUNT(*) AS total_results,
    ROUND(AVG(marks::numeric), 2) AS average_mark,
    MAX(marks) AS highest_mark,
    MIN(marks) AS lowest_mark,
    SUM(marks) AS total_marks
FROM exam_results;


-- Q3: Apply 10% bonus to marks

SELECT 
    result_id,
    marks AS original_marks,
    ROUND((marks * 1.10)::numeric) AS boosted_mark
FROM exam_results;


