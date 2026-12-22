ALTER SESSION SET CONTAINER = XEPDB1;
CREATE USER clinic_user IDENTIFIED BY "<password>";
GRANT CREATE SESSION TO clinic_user;
ALTER USER clinic_user ACCOUNT UNLOCK;

SELECT username, account_status
FROM dba_users
WHERE username = 'CLINIC_USER';
