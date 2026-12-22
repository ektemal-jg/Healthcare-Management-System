-- patients.ctl
OPTIONS (SKIP=1)
LOAD DATA
INFILE 'patients.csv'
BADFILE 'patients.bad'
DISCARDFILE 'patients.dsc'
APPEND
INTO TABLE patients
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
  patient_id, full_name, gender,
  date_of_birth  DATE "YYYY-MM-DD",
  national_id, phone, email, city, blood_type
)
