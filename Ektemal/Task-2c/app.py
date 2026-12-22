from flask import Flask, render_template_string
import sqlite3

app = Flask(__name__)

DATABASE = "clinic.db"


def get_db():
    conn = sqlite3.connect(DATABASE)
    conn.row_factory = sqlite3.Row
    conn.execute("PRAGMA foreign_keys = ON")
    return conn


def create_database():
    conn = get_db()
    cursor = conn.cursor()

    # Table 1: Patients
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS Patients (
            patient_id INTEGER PRIMARY KEY,
            patient_name TEXT NOT NULL,
            age INTEGER,
            phone TEXT,
            diagnosis TEXT
        )
    """)

    # Table 2: Appointments
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS Appointments (
            appointment_id INTEGER PRIMARY KEY,
            patient_id INTEGER,
            doctor_name TEXT,
            appointment_date TEXT,
            status TEXT,
            FOREIGN KEY (patient_id)
            REFERENCES Patients(patient_id)
        )
    """)

    # Insert patient records
    cursor.executemany("""
        INSERT OR IGNORE INTO Patients
        VALUES (?, ?, ?, ?, ?)
    """, [
        (1, "Ahmed Ali", 25, "91234567", "Flu"),
        (2, "Sara Mohammed", 30, "92345678", "Allergy"),
        (3, "Khalid Said", 40, "93456789", "Headache")
    ])

    # Insert appointment records
    cursor.executemany("""
        INSERT OR IGNORE INTO Appointments
        VALUES (?, ?, ?, ?, ?)
    """, [
        (1, 1, "Dr. Ahmed", "2026-12-06", "Confirmed"),
        (2, 2, "Dr. Fatima", "2026-12-07", "Pending"),
        (3, 3, "Dr. Ali", "2026-12-08", "Confirmed")
    ])

    # Remove the previous view
    cursor.execute("DROP VIEW IF EXISTS Appointment_View")

    # Create a Simple View excluding sensitive patient data
    cursor.execute("""
        CREATE VIEW Appointment_View AS
        SELECT
            appointment_id,
            doctor_name,
            appointment_date,
            status
        FROM Appointments
    """)

    conn.commit()
    conn.close()


@app.route("/")
def home():
    conn = get_db()

    # Retrieve patient records
    patients = conn.execute("""
        SELECT patient_id, patient_name, age
        FROM Patients
    """).fetchall()

    # Retrieve appointment records
    appointments = conn.execute("""
        SELECT * FROM Appointments
    """).fetchall()

    # Retrieve Simple View records
    view_data = conn.execute("""
        SELECT * FROM Appointment_View
    """).fetchall()

    conn.close()

    return render_template_string("""
    <h1>Healthcare Clinic Management System</h1>

    <h2>Patients Records</h2>
    <table border="1" cellpadding="8">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Age</th>
    </tr>
    {% for p in patients %}
    <tr>
        <td>{{p.patient_id}}</td>
        <td>{{p.patient_name}}</td>
        <td>{{p.age}}</td>
    </tr>
    {% endfor %}
    </table>

    <h2>Appointments Records</h2>
    <table border="1" cellpadding="8">
    <tr>
        <th>ID</th>
        <th>Patient ID</th>
        <th>Doctor</th>
        <th>Date</th>
        <th>Status</th>
    </tr>
    {% for a in appointments %}
    <tr>
        <td>{{a.appointment_id}}</td>
        <td>{{a.patient_id}}</td>
        <td>{{a.doctor_name}}</td>
        <td>{{a.appointment_date}}</td>
        <td>{{a.status}}</td>
    </tr>
    {% endfor %}
    </table>

    <h2>Simple Appointment View (No Sensitive Patient Data)</h2>
    <table border="1" cellpadding="8">
    <tr>
        <th>ID</th>
        <th>Doctor</th>
        <th>Date</th>
        <th>Status</th>
    </tr>
    {% for v in view_data %}
    <tr>
        <td>{{v.appointment_id}}</td>
        <td>{{v.doctor_name}}</td>
        <td>{{v.appointment_date}}</td>
        <td>{{v.status}}</td>
    </tr>
    {% endfor %}
    </table>
    """, patients=patients,
         appointments=appointments,
         view_data=view_data)


if __name__ == "__main__":
    create_database()
    app.run(debug=True)
