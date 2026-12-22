-- Transcribed from screenshot.
CREATE OR REPLACE VIEW v_patient_summary AS
SELECT
    p.patient_id,
    p.full_name,
    p.diagnosis,
    COUNT(a.appt_id) total_appointments
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id
GROUP BY
    p.patient_id,
    p.full_name,
    p.diagnosis;
SELECT * FROM v_patient_summary;
