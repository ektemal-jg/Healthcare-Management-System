-- Transcribed from screenshot.
CREATE TABLE patients (
    patient_id NUMBER PRIMARY KEY,
    full_name VARCHAR2(100),
    national_id VARCHAR2(30),
    phone VARCHAR2(20),
    diagnosis VARCHAR2(200)
);
CREATE TABLE appointments (
    appt_id NUMBER PRIMARY KEY,
    patient_id NUMBER REFERENCES patients(patient_id),
    doctor_name VARCHAR2(100),
    appt_date VARCHAR2(20),
    status VARCHAR2(20)
);
