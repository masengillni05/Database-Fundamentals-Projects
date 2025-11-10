/*
----------------------------------------------------------------------
Programmer's Name: Nicholas Masengill: CSCI 2020 Section Number:02
Creation Date: 4/17/2025	Date of Last Modification: 4/21/2025
EmailAddress: masengill@etsu.edu
----------------------------------------------------------------------
Purpose -lab 10
Create Simple Clinic Management System
----------------------------------------------------------------------
Identifier dictionary – Not applicable
---------------------------------------------------------------------- 
Notes and Assumptions –
----------------------------------------------------------------------
*/
-- Part 1: 

DROP TABLE Appointments CASCADE CONSTRAINTS;
DROP TABLE Patients CASCADE CONSTRAINTS;
DROP TABLE Doctors CASCADE CONSTRAINTS;

CREATE TABLE Doctors (
    DoctorID NUMBER(5),
    FirstName VARCHAR2(50),
    LastName VARCHAR2(50),
    Specialty VARCHAR2(50),
    CONSTRAINT pk_doc PRIMARY KEY (DoctorID)
);

CREATE TABLE Patients (
    PatientID NUMBER(5),
    FirstName VARCHAR2(50),
    LastName VARCHAR2(50),
    DateOfBirth DATE,
    CONSTRAINT pk_patient PRIMARY KEY (PatientID)
);

CREATE TABLE Appointments (
    AppointmentID NUMBER(5),
    PatientID NUMBER,
    DoctorID NUMBER,
    AppointmentDate DATE,
    Notes VARCHAR2(200),
    CONSTRAINT pk_app PRIMARY KEY (AppointmentID),
    CONSTRAINT fk_patient FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    CONSTRAINT fk_doc FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE CASCADE
);

-- Part 2: INSERT

INSERT INTO Doctors (DoctorID, FirstName, LastName, Specialty) VALUES (1, 'Emily', 'Smith', 'Cardiology');
INSERT INTO Doctors (DoctorID, FirstName, LastName, Specialty) VALUES (2, 'John', 'Doe', 'Pediatrics');

INSERT INTO Patients (PatientID, FirstName, LastName, DateOfBirth) VALUES (1, 'Anna', 'Taylor', DATE '2000-01-15');
INSERT INTO Patients (PatientID, FirstName, LastName, DateOfBirth) VALUES (2, 'Brian', 'Clark', DATE '1995-07-22');
INSERT INTO Patients (PatientID, FirstName, LastName, DateOfBirth) VALUES (3, 'Catherine', 'Lee', DATE '1988-03-30');

INSERT INTO Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate) VALUES (1, 1, 1, DATE '2025-04-20');
INSERT INTO Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate) VALUES (2, 2, 2, DATE '2025-04-21');
INSERT INTO Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate) VALUES (3, 3, 1, DATE '2025-04-22');
INSERT INTO Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate) VALUES (4, 1, 2, DATE '2025-04-23');

-- Part 3: UPDATE

UPDATE Doctors SET Specialty = 'Dermatology' WHERE DoctorID = 2;
UPDATE Patients SET LastName = 'Clarke' WHERE PatientID = 2;
UPDATE Appointments SET AppointmentDate = DATE '2025-04-30' WHERE AppointmentID = 3;
UPDATE Doctors SET DoctorID = 99 WHERE DoctorID = 1;

-- Part 4: DELETE

DELETE FROM Patients WHERE PatientID = 3;
DELETE FROM Doctors WHERE DoctorID = 2;
DELETE FROM Appointments WHERE DoctorID = 2;
DELETE FROM Doctors WHERE DoctorID = 2;

-- Bonus

INSERT INTO Doctors (DoctorID, FirstName, LastName, Specialty) VALUES (3, 'Sarah', 'Hill', 'Neurology');
INSERT INTO Patients (PatientID, FirstName, LastName, DateOfBirth) VALUES (4, 'Jake', 'Martin', DATE '1992-11-12');
INSERT INTO Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate) VALUES (5, 4, 3, DATE '2025-05-01');
DELETE FROM Doctors WHERE DoctorID = 3;




