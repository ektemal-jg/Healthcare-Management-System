CREATE TABLE patients (
  patient_id     NUMBER(6)     CONSTRAINT patients_pk PRIMARY KEY,
  full_name      VARCHAR2(60)  NOT NULL,
  gender         CHAR(1)       CONSTRAINT patients_gender_ck CHECK (gender IN ('M','F')),
  date_of_birth  DATE          NOT NULL,
  national_id    VARCHAR2(12)  NOT NULL CONSTRAINT patients_nid_uk UNIQUE,
  phone          VARCHAR2(15),
  email          VARCHAR2(60),
  city           VARCHAR2(30),
  blood_type     VARCHAR2(3)
) TABLESPACE clinic_ts;

CREATE TABLE appointments (
  appointment_id    NUMBER(8)     CONSTRAINT appt_pk PRIMARY KEY,
  patient_id        NUMBER(6)     NOT NULL
                    CONSTRAINT appt_patient_fk REFERENCES patients(patient_id),
  doctor_name       VARCHAR2(60)  NOT NULL,
  department        VARCHAR2(30)  NOT NULL,
  appointment_date  DATE          NOT NULL,
  diagnosis         VARCHAR2(100),
  fee_omr           NUMBER(7,3)   CONSTRAINT appt_fee_ck CHECK (fee_omr >= 0),
  status            VARCHAR2(10)  CONSTRAINT appt_status_ck
                    CHECK (status IN ('COMPLETED','SCHEDULED','CANCELLED'))
) TABLESPACE clinic_ts;

SELECT table_name, tablespace_name FROM user_tables;
