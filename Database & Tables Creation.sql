CREATE DATABASE Hospital_Management;
USE Hospital_Management;
CREATE TABLE Doctors(DoctorID INT PRIMARY KEY,Name VARCHAR(20),Specialty VARCHAR(20),Phone VARCHAR(20));
DESC Doctors;
CREATE TABLE Patients(PatientID INT PRIMARY KEY,Name VARCHAR(20),Gender CHAR(20) CHECK(gender IN('M','F')), DOB DATE ,Phone VARCHAR(20));
DESC Patients;
CREATE TABLE Appointments(AppointmentID INT PRIMARY KEY ,PatientID INT,DoctorID INt, AppointmentDATE DATE ,Status VARCHAR(20) CHECK (status IN('Scheduled','Completed','Cancelled')),
FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID));
DESC Appointments;
CREATE TABLE Treatments(TreatmentID INT PRIMARY KEY,PatientID INT, DoctorID INt,Immunotherapy VARCHAR(200),Medicine VARCHAR(20),Treatmentdate DATE,
FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID));
DESC Treatments;
CREATE TABLE Bills(BillID INT,PatientID INT,DoctorID INT,AppointmentID INt,Billdate DATE,Amount DECIMAL(10,2),Payment_Status CHAR(20) CHECK(Payment_Status IN('Paid','unpaid','Pending')),
FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID),
FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID));
DESC Bills;

+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| DoctorID  | int         | NO   | PRI | NULL    |       |
| Name      | varchar(20) | YES  |     | NULL    |       |
| Specialty | varchar(20) | YES  |     | NULL    |       |
| Phone     | varchar(20) | YES  |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| PatientID | int         | NO   | PRI | NULL    |       |
| Name      | varchar(20) | YES  |     | NULL    |       |
| Gender    | char(20)    | YES  |     | NULL    |       |
| DOB       | date        | YES  |     | NULL    |       |
| Phone     | varchar(20) | YES  |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+
+-----------------+-------------+------+-----+---------+-------+
| Field           | Type        | Null | Key | Default | Extra |
+-----------------+-------------+------+-----+---------+-------+
| AppointmentID   | int         | NO   | PRI | NULL    |       |
| PatientID       | int         | YES  | MUL | NULL    |       |
| DoctorID        | int         | YES  | MUL | NULL    |       |
| AppointmentDATE | date        | YES  |     | NULL    |       |
| Status          | varchar(20) | YES  |     | NULL    |       |
+-----------------+-------------+------+-----+---------+-------+
+---------------+--------------+------+-----+---------+-------+
| Field         | Type         | Null | Key | Default | Extra |
+---------------+--------------+------+-----+---------+-------+
| TreatmentID   | int          | NO   | PRI | NULL    |       |
| PatientID     | int          | YES  | MUL | NULL    |       |
| DoctorID      | int          | YES  | MUL | NULL    |       |
| Immunotherapy | varchar(200) | YES  |     | NULL    |       |
| Medicine      | varchar(20)  | YES  |     | NULL    |       |
| Treatmentdate | date         | YES  |     | NULL    |       |
+---------------+--------------+------+-----+---------+-------+
+----------------+---------------+------+-----+---------+-------+
| Field          | Type          | Null | Key | Default | Extra |
+----------------+---------------+------+-----+---------+-------+
| BillID         | int           | YES  |     | NULL    |       |
| PatientID      | int           | YES  | MUL | NULL    |       |
| DoctorID       | int           | YES  | MUL | NULL    |       |
| AppointmentID  | int           | YES  | MUL | NULL    |       |
| Billdate       | date          | YES  |     | NULL    |       |
| Amount         | decimal(10,2) | YES  |     | NULL    |       |
| Payment_Status | char(20)      | YES  |     | NULL    |       |
+----------------+---------------+------+-----+---------+-------+