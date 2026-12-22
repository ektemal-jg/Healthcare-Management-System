-- appointments.ctl
OPTIONS (SKIP=1)
LOAD DATA
INFILE 'appointments.csv'
BADFILE 'appointments.bad'
DISCARDFILE 'appointments.dsc'
APPEND
INTO TABLE appointments
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
  appointment_id, patient_id, doctor_name, department,
  appointment_date  DATE "YYYY-MM-DD",
  diagnosis, fee_omr, status
)
