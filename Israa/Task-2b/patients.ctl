LOAD DATA
INFILE 'patients.csv'
APPEND
INTO TABLE patients
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
(patient_id, full_name, national_id, phone, diagnosis)
