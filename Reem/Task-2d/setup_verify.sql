-- As SYSTEM
CREATE OR REPLACE DIRECTORY clinic_backup_dir AS 'C:\clinic\backup';
GRANT READ, WRITE ON DIRECTORY clinic_backup_dir TO clinic_owner;

SELECT COUNT(*) FROM appointments;
-- 25

SELECT * FROM patient_visit_summary_v;

Oracle 10g also can restore a table that was accidentally dropped from the recycle bin—without the need for a dump file—by using the FLASHBACK TABLE appointments TO BEFORE DROP.
