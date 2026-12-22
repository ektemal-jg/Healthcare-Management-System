OPTIONS (SKIP=1)
LOAD DATA
INFILE 'Appointments.csv'
APPEND
INTO TABLE clinic_user.Appointments
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
appointment_id INTEGER EXTERNAL,
patient_id INTEGER EXTERNAL,
doctor_name CHAR,
appointment_date DATE "DD-MON-RR",
status CHAR
)
