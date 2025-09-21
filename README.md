# Hospital Management Database Project

## Description

This project implements a simple **Hospital Management** system database using MySQL / MariaDB.  
It models three tables:

- **Patients** — stores patient information (ID, name, date of birth, contact).
- **Doctors** — stores doctor information (ID, name, specialization).
- **Appointments** — links patients with doctors, with date and description.

It also includes sample data and several useful SQL queries.

## Database Schema

1. `Patients`  
   - PatientID (INT, Primary Key)  
   - FirstName (VARCHAR(50))  
   - LastName (VARCHAR(50))  
   - DateOfBirth (DATE)  
   - ContactNumber (VARCHAR(20))  

2. `Doctors`  
   - DoctorID (INT, Primary Key)  
   - FirstName (VARCHAR(50))  
   - LastName (VARCHAR(50))  
   - Specialization (VARCHAR(100))  

3. `Appointments`  
   - AppointmentID (INT, Primary Key)  
   - PatientID (INT, Foreign Key → Patients)  
   - DoctorID (INT, Foreign Key → Doctors)  
   - AppointmentDate (DATE)  
   - Description (VARCHAR(255))  

## Sample Data

The database is pre-populated with sample records:

- 3 Patients  
- 2 Doctors  
- 2 Appointments  

## Queries Included

The SQL file includes five simple but useful queries:

1. Show all patients and their appointments  
2. Show all doctors along with patients they treated  
3. Count how many patients are registered  
4. Find all appointments scheduled after today  
5. List doctors ordered by their specialization  

These cover basic SQL operations like `JOIN`, `COUNT`, `WHERE`, and `ORDER BY`.

## How to Run

1. Import or run the SQL file in MySQL / MariaDB.  
2. Ensure the database `HospitalManagement` is created and used.  
3. Execute the query section to see results based on sample data.

## Video

Here is a video demonstration or presentation related to the project:  
[Watch the video](https://drive.google.com/file/d/1QJEva9yYTyLuu39Gju8F2lXfsoAq6t8w/view?usp=sharing)

---
