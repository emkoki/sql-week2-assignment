-- ============================================
-- Section E: Window Functions
-- Name: Emman
-- Date: 2026-04-19
-- ============================================
-- Q1: ROW_NUMBER() ordered by highest mark to lowest

set search_path to nairobi_academy;

SELECT 
    result_id,
    student_id,
    marks,
    ROW_NUMBER() OVER (ORDER BY marks DESC) AS row_num
FROM exam_results;


-- Q2: Compare RANK() and DENSE_RANK()

SELECT 
    result_id,
    marks,
    RANK() OVER (ORDER BY marks DESC) AS rank_col,
    DENSE_RANK() OVER (ORDER BY marks DESC) AS dense_rank_col
FROM exam_results;


-- Q3: Divide results into 3 performance bands

SELECT 
    result_id,
    marks,
    NTILE(3) OVER (ORDER BY marks DESC) AS band
FROM exam_results;


-- Q4: Each student's personal average mark

SELECT 
    student_id,
    marks,
    ROUND(AVG(marks) OVER (PARTITION BY student_id)::numeric, 2) AS student_avg
FROM exam_results;


-- Q5: LAG to show previous result and calculate improvement

SELECT 
    result_id,
    student_id,
    marks,
    LAG(marks) OVER (PARTITION BY student_id ORDER BY exam_date) AS previous_marks,
    marks - LAG(marks) OVER (PARTITION BY student_id ORDER BY exam_date) AS improvement
FROM exam_results;

