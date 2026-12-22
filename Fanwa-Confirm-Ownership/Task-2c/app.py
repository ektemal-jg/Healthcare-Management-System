from flask import Flask 
import sqlite3 
 
app = Flask(__name__) 
DATABASE = "clinic.db" 
 
def create_database(): 
    conn = sqlite3.connect(DATABASE) 
    cursor = conn.cursor() 
 
    cursor.execute(""" 
        CREATE TABLE IF NOT EXISTS patients ( 
            patient_id INTEGER PRIMARY KEY, 
            patient_name TEXT NOT NULL, 
            age INTEGER, 
            phone TEXT 
        ) 
    """) 
 
    cursor.execute(""" 
        CREATE TABLE IF NOT EXISTS appointments ( 
            appointment_id INTEGER PRIMARY KEY, 
            patient_id INTEGER NOT NULL, 
            doctor_name TEXT, 
            appointment_date TEXT, 
            status TEXT, 
            FOREIGN KEY (patient_id) 
                REFERENCES patients(patient_id) 
        ) 
    """) 
 
    cursor.executemany(""" 
        INSERT OR IGNORE INTO patients 
        (patient_id, patient_name, age, phone) 
        VALUES (?, ?, ?, ?) 
    """, [ 
        (1, "Sara Ahmed", 25, "90001111"), 
        (2, "Ali Hassan", 34, "90002222"), 
        (3, "Maryam Said", 29, "90003333") 
    ]) 
 
    cursor.executemany(""" 
        INSERT OR IGNORE INTO appointments 
        (appointment_id, patient_id, doctor_name, 
         appointment_date, status) 
        VALUES (?, ?, ?, ?, ?) 
    """, [ 
        (101, 1, "Dr. Ahmed", "2026-12-21", "Confirmed"), 
        (102, 2, "Dr. Fatima", "2026-12-22", "Pending"), 
        (103, 3, "Dr. Ahmed", "2026-12-23", "Completed") 
    ]) 
 
    cursor.execute(""" 
        CREATE VIEW IF NOT EXISTS clinic_appointment_view AS 
        SELECT 
            patients.patient_name, 
            appointments.doctor_name, 
            appointments.appointment_date, 
            appointments.status 
        FROM patients 
        JOIN appointments 
          ON patients.patient_id = appointments.patient_id 
    """) 
 
    conn.commit() 
    conn.close() 
 
@app.route("/") 
def home(): 
    return "Healthcare Clinic Management System" 
 
@app.route("/patients") 
def show_patients(): 
    conn = sqlite3.connect(DATABASE) 
    cursor = conn.cursor() 
    cursor.execute("SELECT * FROM patients") 
    records = cursor.fetchall() 
    conn.close() 
    return str(records) 
 
@app.route("/appointments") 
def show_appointments(): 
    conn = sqlite3.connect(DATABASE) 
    cursor = conn.cursor() 
    cursor.execute("SELECT * FROM clinic_appointment_view") 
    records = cursor.fetchall() 
    conn.close() 
    return str(records) 
 
if __name__ == "__main__": 
    create_database() 
    app.run(debug=True)
