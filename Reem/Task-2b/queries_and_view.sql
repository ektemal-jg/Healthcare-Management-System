SELECT COUNT(*) AS total_patients     FROM patients;
SELECT COUNT(*) AS total_appointments FROM appointments;
SELECT * FROM patients ORDER BY patient_id;
SELECT * FROM appointments ORDER BY appointment_id;

CREATE OR REPLACE VIEW patient_visit_summary_v AS
SELECT p.patient_id,
       p.full_name,
       p.gender,
       TRUNC(MONTHS_BETWEEN(SYSDATE, p.date_of_birth) / 12)  AS age,
       p.city,
       a.department,
       a.doctor_name,
       a.appointment_date                                    AS visit_date,
       a.status,
       COUNT(a.appointment_id) OVER (PARTITION BY p.patient_id) AS total_visits
FROM   patients p
JOIN   appointments a
       ON p.patient_id = a.patient_id
WHERE  a.status <> 'CANCELLED'
WITH READ ONLY;

SELECT national_id FROM patient_visit_summary_v;
-- ORA-00904: "NATIONAL_ID": invalid identifier

UPDATE patient_visit_summary_v SET city = 'Muscat' WHERE patient_id = 1001;
-- Error: data manipulation is not allowed on a read-only view
