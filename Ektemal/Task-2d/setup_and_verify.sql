ALTER SESSION SET CONTAINER = XEPDB1;
CREATE DIRECTORY clinic_backup
AS 'D:\OracleBackup';
GRANT READ, WRITE ON DIRECTORY clinic_backup
TO clinic_user;
GRANT CREATE TABLE TO clinic_user;

SELECT *
FROM clinic_user.Appointments
WHERE appointment_id = 2;

SELECT COUNT(*) AS total_appointments
FROM clinic_user.Appointments;
