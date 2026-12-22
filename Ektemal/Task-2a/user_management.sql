ALTER SESSION SET CONTAINER = XEPDB1;
SHOW CON_NAME

CREATE USER clinic_receptionist
IDENTIFIED BY "<password>";
CREATE ROLE receptionist_role;
GRANT CREATE SESSION TO receptionist_role;
GRANT receptionist_role TO clinic_receptionist;

ALTER SYSTEM SET RESOURCE_LIMIT = TRUE;
CREATE PROFILE receptionist_profile LIMIT
    SESSIONS_PER_USER 2
    IDLE_TIME 15
    FAILED_LOGIN_ATTEMPTS 3
    PASSWORD_LIFE_TIME 90;
ALTER USER clinic_receptionist
PROFILE receptionist_profile;

SELECT profile, resource_name, limit
FROM dba_profiles
WHERE profile = 'RECEPTIONIST_PROFILE'
AND resource_name IN ('SESSIONS_PER_USER',
'IDLE_TIME', 'FAILED_LOGIN_ATTEMPTS', 'PASSWORD_LIFE_TIME');
SELECT username, profile FROM dba_users
WHERE username = 'CLINIC_RECEPTIONIST';


ALTER USER clinic_receptionist ACCOUNT LOCK;

ALTER USER clinic_receptionist ACCOUNT UNLOCK;

SELECT username, account_status
FROM dba_users
WHERE username = 'CLINIC_RECEPTIONIST';

SELECT grantee, granted_role FROM dba_role_privs WHERE grantee = 'CLINIC_RECEPTIONIST';

SELECT grantee, privilege FROM dba_sys_privs WHERE grantee = 'RECEPTIONIST_ROLE';
