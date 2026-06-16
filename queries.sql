-- ============================================================
-- Healthcare Operations Analytics - 20 SQL Analytical Tasks
-- Capstone Project Guide — Student 3
-- ============================================================

-- Q1: Patient details for patients older than 60.
SELECT *
FROM dim_patient
WHERE age > 60
ORDER BY age DESC;

-- Q2: Appointments with same-day bookings (wait days = 0) where an SMS was received.
SELECT *
FROM fact_appointments
WHERE wait_days = 0
  AND sms_received = 1;

-- Q3: Total number of appointments recorded.
SELECT COUNT(*) AS total_appointments
FROM fact_appointments;

-- Q4: Average age of all patients.
SELECT ROUND(AVG(age), 2) AS average_age
FROM dim_patient;

-- Q5: List of unique clinic neighbourhoods.
SELECT DISTINCT neighbourhood_name
FROM dim_neighbourhood
ORDER BY neighbourhood_name;

-- Q6: Maximum and minimum wait times recorded.
SELECT 
    MAX(wait_days) AS max_wait_days,
    MIN(wait_days) AS min_wait_days
FROM fact_appointments;

-- Q7: Total appointment volume by no-show status.
SELECT 
    CASE WHEN no_show = 1 THEN 'No-Show' ELSE 'Showed Up' END AS attendance_status,
    COUNT(*) AS total_appointments
FROM fact_appointments
GROUP BY no_show
ORDER BY no_show;

-- Q8: Appointment volume grouped by day of the week.
SELECT 
    TO_CHAR(appointment_day, 'Day') AS day_of_week,
    EXTRACT(DOW FROM appointment_day) AS day_number,
    COUNT(*) AS total_appointments
FROM fact_appointments
GROUP BY TO_CHAR(appointment_day, 'Day'), EXTRACT(DOW FROM appointment_day)
ORDER BY day_number;

-- Q9: Patient ID, age, and neighbourhood name for all appointments (using JOINs).
SELECT 
    p.patient_id,
    p.age,
    n.neighbourhood_name
FROM fact_appointments f
JOIN dim_patient p ON f.patient_id = p.patient_id
JOIN dim_neighbourhood n ON f.neighbourhood_id = n.neighbourhood_id;

-- Q10: Clinic locations with more than 1,000 scheduled appointments.
SELECT 
    n.neighbourhood_name,
    COUNT(*) AS appointment_count
FROM fact_appointments f
JOIN dim_neighbourhood n ON f.neighbourhood_id = n.neighbourhood_id
GROUP BY n.neighbourhood_name
HAVING COUNT(*) > 1000
ORDER BY appointment_count DESC;

-- Q11: Clinic neighbourhood names in uppercase.
SELECT 
    neighbourhood_id,
    UPPER(neighbourhood_name) AS neighbourhood_upper
FROM dim_neighbourhood
ORDER BY neighbourhood_id;

-- Q12: Patient profile combining ID and gender (e.g., 'Patient 12345 (Female)').
SELECT 
    patient_id,
    CONCAT('Patient ', patient_id, ' (', gender, ')') AS patient_profile
FROM dim_patient;

-- Q13: First 4 characters of patient age groups.
SELECT DISTINCT
    age_group,
    LEFT(age_group, 4) AS age_group_short
FROM dim_patient
ORDER BY age_group;

-- Q14: Position of the space character in the age group strings.
SELECT DISTINCT
    age_group,
    POSITION(' ' IN age_group) AS space_position
FROM dim_patient
ORDER BY age_group;

-- Q15: Patient records with 'Young Adult' replaced by 'Youth'.
SELECT 
    patient_id,
    gender,
    age,
    REPLACE(age_group, 'Young Adult', 'Youth') AS age_group,
    scholarship,
    hypertension,
    diabetes,
    alcoholism,
    handicap
FROM dim_patient;

-- Q16: Clinic neighbourhoods starting with 'SAN' or ending with 'A' (using LIKE).
SELECT *
FROM dim_neighbourhood
WHERE neighbourhood_name LIKE 'SAN%'
   OR neighbourhood_name LIKE '%A'
ORDER BY neighbourhood_name;

-- Q17: Appointments for patients with both hypertension and diabetes (using a subquery).
SELECT *
FROM fact_appointments
WHERE patient_id IN (
    SELECT patient_id
    FROM dim_patient
    WHERE hypertension = 1
      AND diabetes = 1
);

-- Q18: Appointment ID, patient age, clinic neighbourhood, and attendance status.
SELECT 
    f.appointment_id,
    p.age AS patient_age,
    n.neighbourhood_name AS clinic_neighbourhood,
    CASE WHEN f.no_show = 1 THEN 'No-Show' ELSE 'Showed Up' END AS attendance_status
FROM fact_appointments f
JOIN dim_patient p ON f.patient_id = p.patient_id
JOIN dim_neighbourhood n ON f.neighbourhood_id = n.neighbourhood_id
ORDER BY f.appointment_id;

-- Q19: Total number of no-show cases across different age groups.
SELECT 
    p.age_group,
    COUNT(*) AS total_no_shows
FROM fact_appointments f
JOIN dim_patient p ON f.patient_id = p.patient_id
WHERE f.no_show = 1
GROUP BY p.age_group
ORDER BY total_no_shows DESC;

-- Q20: Appointments with wait times longer than the overall average wait time (using a CTE).
WITH avg_wait AS (
    SELECT AVG(wait_days) AS avg_wait_days
    FROM fact_appointments
)
SELECT 
    f.appointment_id,
    f.patient_id,
    f.wait_days,
    ROUND(aw.avg_wait_days::numeric, 2) AS overall_avg_wait
FROM fact_appointments f
CROSS JOIN avg_wait aw
WHERE f.wait_days > aw.avg_wait_days
ORDER BY f.wait_days DESC;
