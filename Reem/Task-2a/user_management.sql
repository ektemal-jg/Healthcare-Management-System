CREATE ROLE receptionist_role;

GRANT CREATE SESSION TO receptionist_role;
GRANT SELECT ON clinic_owner.patient_visit_summary_v TO receptionist_role;
GRANT INSERT ON clinic_owner.appointments TO receptionist_role;
GRANT UPDATE (appointment_date, status) ON clinic_owner.appointments TO receptionist_role;

CREATE USER reception01 IDENTIFIED BY <PASSWORD>
  DEFAULT TABLESPACE clinic_ts
  TEMPORARY TABLESPACE temp;

GRANT receptionist_role TO reception01;

SELECT grantee, granted_role FROM dba_role_privs WHERE grantee = 'RECEPTION01';
SELECT role, privilege FROM role_sys_privs WHERE role = 'RECEPTIONIST_ROLE';
SELECT owner, table_name, column_name, privilege FROM role_tab_privs WHERE role = 'RECEPTIONIST_ROLE';

 ALTER SYSTEM SET RESOURCE_LIMIT = TRUE;

CREATE PROFILE clinic_staff_profile LIMIT
  SESSIONS_PER_USER      2
  IDLE_TIME              15
  CONNECT_TIME           480
  FAILED_LOGIN_ATTEMPTS  3
  PASSWORD_LOCK_TIME     1
  PASSWORD_LIFE_TIME     90
  PASSWORD_GRACE_TIME    7;

ALTER USER reception01 PROFILE clinic_staff_profile;

SELECT resource_name, resource_type, limit FROM dba_profiles
WHERE  profile = 'CLINIC_STAFF_PROFILE' AND limit <> 'DEFAULT';

SELECT username, account_status, profile, default_tablespace
FROM   dba_users WHERE username = 'RECEPTION01';

CONNECT reception01/<PASSWORD>

SELECT patient_id, full_name, department, visit_date, status
FROM   clinic_owner.patient_visit_summary_v WHERE ROWNUM <= 5;

SELECT national_id, phone FROM clinic_owner.patients;
-- ORA-00942: table or view does not exist

UPDATE clinic_owner.appointments SET status = 'COMPLETED' WHERE appointment_id = 5006;
-- 1 row updated.
UPDATE clinic_owner.appointments SET fee_omr = 0 WHERE appointment_id = 5006;
-- ORA-01031: insufficient privileges
ROLLBACK;

ALTER USER reception01 ACCOUNT LOCK;
SELECT username, account_status FROM dba_users WHERE username = 'RECEPTION01';
ALTER USER reception01 ACCOUNT UNLOCK;
SELECT username, account_status FROM dba_users WHERE username = 'RECEPTION01';

REVOKE INSERT ON clinic_owner.appointments FROM receptionist_role;
SELECT table_name, column_name, privilege FROM role_tab_privs WHERE role = 'RECEPTIONIST_ROLE';

ALTER USER reception01 PASSWORD EXPIRE;
SELECT username, account_status FROM dba_users WHERE username = 'RECEPTION01';
