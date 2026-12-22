CREATE TABLE clinic_user.Patients (
    patient_id NUMBER PRIMARY KEY,
    patient_name VARCHAR2(100) NOT NULL,
    age NUMBER,
    phone VARCHAR2(20),
    diagnosis VARCHAR2(100)
);

CREATE TABLE clinic_user.Appointments(
    appointment_id NUMBER PRIMARY KEY,
    patient_id NUMBER,
    doctor_name VARCHAR2(100),
    appointment_date DATE,
    status VARCHAR2(20),
    FOREIGN KEY (patient_id)
    REFERENCES clinic_user.Patients(patient_id)
);
