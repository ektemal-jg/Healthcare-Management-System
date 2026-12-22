CREATE TABLE patients (
    patient_id     INTEGER PRIMARY KEY,
    full_name      TEXT    NOT NULL,
    gender         TEXT    CHECK (gender IN ('M','F')),
    date_of_birth  TEXT    NOT NULL,
    national_id    TEXT    NOT NULL UNIQUE,
    phone          TEXT,
    email          TEXT,
    city           TEXT,
    blood_type     TEXT
);

CREATE TABLE appointments (
    appointment_id    INTEGER PRIMARY KEY,
    patient_id        INTEGER NOT NULL REFERENCES patients(patient_id),
    doctor_name       TEXT    NOT NULL,
    department        TEXT    NOT NULL,
    appointment_date  TEXT    NOT NULL,
    diagnosis         TEXT,
    fee_omr           REAL    CHECK (fee_omr >= 0),
    status            TEXT    CHECK (status IN ('COMPLETED','SCHEDULED','CANCELLED'))
);

CREATE VIEW patient_directory_v AS
SELECT patient_id, full_name, gender, city
FROM   patients;
