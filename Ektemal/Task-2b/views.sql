CREATE OR REPLACE VIEW clinic_user.Clinic_Complex_View AS
SELECT
    a.appointment_id,
    p.patient_name,
    a.doctor_name,
    a.appointment_date,
    a.status
FROM clinic_user.Patients p
JOIN clinic_user.Appointments a
ON p.patient_id = a.patient_id;

SELECT * FROM clinic_user.Clinic_Complex_View;

CREATE OR REPLACE VIEW clinic_user.Clinic_Complex_View AS
SELECT a.appointment_id,
       a.doctor_name,
       a.appointment_date,
       a.status
FROM clinic_user.Patients p
JOIN clinic_user.Appointments a
ON p.patient_id = a.patient_id;

GRANT SELECT ON clinic_user.Clinic_Complex_View
TO receptionist_role;
