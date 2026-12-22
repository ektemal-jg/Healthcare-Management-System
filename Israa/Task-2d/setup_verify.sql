-- Transcribed from screenshots.
CREATE OR REPLACE DIRECTORY dp_backup_dir AS 'C:\oracle_backups';
GRANT READ, WRITE ON DIRECTORY dp_backup_dir TO hosp_admin;
SELECT * FROM v_patient_summary;
