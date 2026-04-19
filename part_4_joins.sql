-- ============================================
-- Section D: SQL JOINs
-- Name: EMMAN
-- Date: 2026-04-19
-- ============================================
-- Q1: INNER JOIN appointments with patient and doctor names

set search_path to city_hospital;

SELECT 
    a.appointment_id,
    p.full_name AS patient_name,
    d.full_name AS doctor_name,
    a.appt_date,
    a.diagnosis
FROM appointments a
INNER JOIN patients p ON a.patient_id = p.patient_id
INNER JOIN doctors d ON a.doctor_id = d.doctor_id;


-- Q2: LEFT JOIN to show all patients, with appointment info if exists

SELECT 
    p.patient_id,
    p.full_name AS patient_name,
    a.appt_date,
    a.diagnosis
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id;


SELECT 
    d.doctor_id,
    d.full_name AS doctor_name,
    p.full_name AS patient_name
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
LEFT JOIN patients p ON a.patient_id = p.patient_id;


-- Q4: Find patients who have never had an appointment

SELECT 
    p.full_name,
    p.city
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;


-- Q5: Three-table join for appointment, patient, doctor, and medicine

SELECT 
    a.appointment_id,
    p.full_name AS patient_name,
    d.full_name AS doctor_name,
    pr.medicine_name
FROM appointments a
INNER JOIN patients p ON a.patient_id = p.patient_id
INNER JOIN doctors d ON a.doctor_id = d.doctor_id
INNER JOIN prescriptions pr ON a.appointment_id = pr.appointment_id;








