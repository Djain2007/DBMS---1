-- Create the database
CREATE DATABASE HospitalManagement;
USE HospitalManagement;

-- Create Patients table
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DateOfBirth DATE,
    ContactNumber VARCHAR(20)
);

-- Create Doctors table
CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Specialization VARCHAR(100)
);

-- Create Appointments table with foreign keys
CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Description VARCHAR(255),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

-- Insert data into Patients table
INSERT INTO Patients (PatientID, FirstName, LastName, DateOfBirth, ContactNumber) VALUES
(1, 'John', 'Doe', '1990-05-15', '555-1234'),
(2, 'Jane', 'Smith', '1985-11-20', '555-5678'),
(3, 'Peter', 'Jones', '1978-02-10', '555-9876');

-- Insert data into Doctors table
INSERT INTO Doctors (DoctorID, FirstName, LastName, Specialization) VALUES
(101, 'Alice', 'Williams', 'Cardiology'),
(102, 'Robert', 'Brown', 'Pediatrics');

-- Insert data into Appointments table
INSERT INTO Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate, Description) VALUES
(1001, 1, 101, '2025-09-18', 'Routine check-up'),
(1002, 2, 102, '2025-09-20', 'Pediatric consultation');

-- Query 1: Find patients admitted in the last 7 days
SELECT *
FROM Patients
WHERE PatientID IN (
    SELECT PatientID
    FROM Appointments
    WHERE AppointmentDate >= DATE('now', '-7 days')
);

-- Query 2: List all doctors and their specializations
SELECT FirstName, LastName, Specialization
FROM Doctors;

-- Query 3: Find all appointments for a specific patient (e.g., Jane Smith)
SELECT A.AppointmentDate, A.Description, D.FirstName AS DoctorFirstName, D.LastName AS DoctorLastName
FROM Appointments AS A
JOIN Patients AS P ON A.PatientID = P.PatientID
JOIN Doctors AS D ON A.DoctorID = D.DoctorID
WHERE P.FirstName = 'Jane' AND P.LastName = 'Smith';

-- Query 4: Count the number of appointments per doctor
SELECT D.FirstName, D.LastName, COUNT(A.AppointmentID) AS NumberOfAppointments
FROM Doctors AS D
JOIN Appointments AS A ON D.DoctorID = A.DoctorID
GROUP BY D.DoctorID;

-- Query 5: Find the most recent appointment for each patient
SELECT P.FirstName, P.LastName, MAX(A.AppointmentDate) AS LastAppointmentDate
FROM Patients AS P
JOIN Appointments AS A ON P.PatientID = A.PatientID
GROUP BY P.PatientID;