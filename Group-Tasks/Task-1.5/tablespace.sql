CREATE TABLESPACE clinic_ts
  DATAFILE 'clinic_ts01.dbf' SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 200M
  EXTENT MANAGEMENT LOCAL
  SEGMENT SPACE MANAGEMENT AUTO;

SELECT tablespace_name, status, contents, extent_management, segment_space_management
FROM   dba_tablespaces
WHERE  tablespace_name = 'CLINIC_TS';

SELECT file_id, file_name, bytes/1024/1024 AS size_mb,
       autoextensible, maxbytes/1024/1024 AS max_mb
FROM   dba_data_files
WHERE  tablespace_name = 'CLINIC_TS';

ALTER TABLESPACE clinic_ts
  ADD DATAFILE 'clinic_ts02.dbf' SIZE 20M
  AUTOEXTEND ON NEXT 5M MAXSIZE 100M;

ALTER DATABASE DATAFILE <file_id> RESIZE 30M;

ALTER TABLESPACE clinic_ts READ ONLY;
SELECT tablespace_name, status FROM dba_tablespaces WHERE tablespace_name = 'CLINIC_TS';

ALTER TABLESPACE clinic_ts READ WRITE;
SELECT tablespace_name, status FROM dba_tablespaces WHERE tablespace_name = 'CLINIC_TS';

ALTER TABLESPACE clinic_ts OFFLINE NORMAL;
SELECT tablespace_name, status FROM dba_tablespaces WHERE tablespace_name = 'CLINIC_TS';

ALTER TABLESPACE clinic_ts ONLINE;
SELECT tablespace_name, status FROM dba_tablespaces WHERE tablespace_name = 'CLINIC_TS';

SELECT tablespace_name, ROUND(SUM(bytes)/1024/1024, 2) AS free_mb
FROM   dba_free_space
WHERE  tablespace_name = 'CLINIC_TS'
GROUP  BY tablespace_name;
