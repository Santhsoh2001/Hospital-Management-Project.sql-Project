CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    gender CHAR(1) CHECK (gender IN ('M','F')),
    dob DATE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(100),
    blood_group VARCHAR(5)
);

INSERT INTO Patients (first_name, last_name, gender, dob, phone, address, blood_group) VALUES
('Arjun','Kumar','M','1995-03-12','9876543210','Chennai','O+'),
('Priya','Ravi','F','1998-07-22','9876501234','Madurai','A+'),
('Suresh','M','M','1988-01-15','9812345678','Coimbatore','B+'),
('Meena','K','F','2000-05-19','9789012345','Trichy','AB-'),
('Rahul','V','M','1993-09-10','9845671230','Salem','O-'),
('Lakshmi','S','F','1992-11-30','9786543210','Erode','A-'),
('Vignesh','R','M','1996-04-21','9765432109','Chennai','B-'),
('Anitha','P','F','1999-12-10','9754321987','Madurai','O+'),
('Karthik','N','M','1987-06-17','9743219876','Coimbatore','AB+'),
('Divya','M','F','1994-08-09','9732109876','Salem','O+'),
('Manoj','K','M','1990-02-23','9721098765','Chennai','B+'),
('Revathi','S','F','1997-03-19','9710987654','Trichy','A+'),
('Sathish','V','M','1989-07-11','9709876543','Madurai','O-'),
('Gayathri','L','F','1995-05-25','9698765432','Chennai','AB+'),
('Deepak','P','M','1992-10-01','9687654321','Coimbatore','A+');

select * from Patients;

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    specialization VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    experience_years INT CHECK (experience_years >= 0),
    department_id INT
);

INSERT INTO Doctors (first_name,last_name,specialization,phone,email,experience_years,department_id) VALUES
('Ramesh','K','Cardiologist','9000011111','ramesh.k@hospital.com',12,1),
('Sneha','R','Neurologist','9000011112','sneha.r@hospital.com',10,2),
('Vijay','S','Orthopedic','9000011113','vijay.s@hospital.com',8,3),
('Kavitha','M','Dermatologist','9000011114','kavitha.m@hospital.com',6,4),
('Mohan','L','Pediatrician','9000011115','mohan.l@hospital.com',15,5),
('Anjali','P','Gynecologist','9000011116','anjali.p@hospital.com',9,6),
('Kiran','R','ENT Specialist','9000011117','kiran.r@hospital.com',7,7),
('Sundar','T','General Physician','9000011118','sundar.t@hospital.com',20,8),
('Nisha','V','Oncologist','9000011119','nisha.v@hospital.com',11,9),
('Aravind','B','Urologist','9000011120','aravind.b@hospital.com',13,10),
('Geetha','S','Psychiatrist','9000011121','geetha.s@hospital.com',8,11),
('Prakash','N','Dentist','9000011122','prakash.n@hospital.com',14,12),
('Revathi','D','Cardiologist','9000011123','revathi.d@hospital.com',5,1),
('Hari','K','Orthopedic','9000011124','hari.k@hospital.com',9,3),
('Meera','R','Pediatrician','9000011125','meera.r@hospital.com',6,5);
select * from Doctors;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL,
    location VARCHAR(50),
    head_doctor_id INT,
    floor_no INT,
    established_year INT,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE
);

INSERT INTO Departments (dept_name,location,head_doctor_id,floor_no,established_year,phone,email) VALUES
('Cardiology','Block A',1,2,1990,'0441234567','cardiology@hospital.com'),
('Neurology','Block B',2,3,1992,'0441234568','neurology@hospital.com'),
('Orthopedics','Block C',3,4,1995,'0441234569','orthopedics@hospital.com'),
('Dermatology','Block D',4,5,2000,'0441234570','dermatology@hospital.com'),
('Pediatrics','Block E',5,1,1998,'0441234571','pediatrics@hospital.com'),
('Gynecology','Block F',6,2,2001,'0441234572','gynecology@hospital.com'),
('ENT','Block G',7,3,1996,'0441234573','ent@hospital.com'),
('General Medicine','Block H',8,1,1985,'0441234574','general@hospital.com'),
('Oncology','Block I',9,6,2005,'0441234575','oncology@hospital.com'),
('Urology','Block J',10,4,2008,'0441234576','urology@hospital.com'),
('Psychiatry','Block K',11,2,2010,'0441234577','psychiatry@hospital.com'),
('Dentistry','Block L',12,5,2003,'0441234578','dentistry@hospital.com'),
('Cardiology Special','Block A2',13,2,2015,'0441234579','cardiospecial@hospital.com'),
('Ortho Special','Block C2',14,3,2012,'0441234580','orthospecial@hospital.com'),
('Child Care','Block E2',15,1,2018,'0441234581','childcare@hospital.com');
select*from Departments;


CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',
    remarks VARCHAR(100),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Appointments (patient_id,doctor_id,appointment_date,appointment_time,status,remarks) VALUES
(1,1,'2025-08-01','10:00:00','Scheduled','Follow-up check'),
(2,2,'2025-08-02','11:00:00','Completed','Migraine issue'),
(3,3,'2025-08-03','09:30:00','Cancelled','Leg fracture'),
(4,4,'2025-08-04','15:00:00','Scheduled','Skin rash'),
(5,5,'2025-08-05','14:00:00','Completed','Child fever'),
(6,6,'2025-08-06','13:30:00','Scheduled','Pregnancy scan'),
(7,7,'2025-08-07','16:00:00','Scheduled','Ear pain'),
(8,8,'2025-08-08','12:00:00','Completed','General fever'),
(9,9,'2025-08-09','11:30:00','Scheduled','Cancer review'),
(10,10,'2025-08-10','10:30:00','Scheduled','Kidney pain'),
(11,11,'2025-08-11','09:00:00','Completed','Depression counselling'),
(12,12,'2025-08-12','14:30:00','Scheduled','Dental pain'),
(13,13,'2025-08-13','15:00:00','Scheduled','Heart check'),
(14,14,'2025-08-14','16:00:00','Cancelled','Knee injury'),
(15,15,'2025-08-15','10:00:00','Scheduled','Child cough');
select*from Appointments;

CREATE TABLE Bills (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    appointment_id INT,
    bill_date DATE NOT NULL,
    total_amount DECIMAL(10,2) CHECK(total_amount >= 0),
    paid_amount DECIMAL(10,2) DEFAULT 0,
    payment_mode VARCHAR(20) CHECK(payment_mode IN ('Cash','Card','UPI')),
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

INSERT INTO Bills (patient_id,appointment_id,bill_date,total_amount,paid_amount,payment_mode,status) VALUES
(1,1,'2025-08-01',1500.00,1500.00,'Cash','Paid'),
(2,2,'2025-08-02',2000.00,2000.00,'Card','Paid'),
(3,3,'2025-08-03',3000.00,0.00,'Cash','Pending'),
(4,4,'2025-08-04',1200.00,1200.00,'UPI','Paid'),
(5,5,'2025-08-05',2500.00,2500.00,'Card','Paid'),
(6,6,'2025-08-06',1800.00,1800.00,'Cash','Paid'),
(7,7,'2025-08-07',1100.00,1100.00,'UPI','Paid'),
(8,8,'2025-08-08',1000.00,1000.00,'Cash','Paid'),
(9,9,'2025-08-09',5000.00,2000.00,'Card','Partial'),
(10,10,'2025-08-10',3000.00,0.00,'UPI','Pending'),
(11,11,'2025-08-11',2200.00,2200.00,'Cash','Paid'),
(12,12,'2025-08-12',900.00,900.00,'UPI','Paid'),
(13,13,'2025-08-13',1500.00,1500.00,'Cash','Paid'),
(14,14,'2025-08-14',2800.00,1000.00,'Card','Partial'),
(15,15,'2025-08-15',1300.00,0.00,'UPI','Pending');
select* from Bills;

-- logical and Order by class:
-- Patients from Chennai AND blood group O+
SELECT first_name, last_name, address, blood_group 
FROM Patients
WHERE address = 'Chennai' AND blood_group = 'O+';

-- Patients who are Female OR from Madurai
SELECT first_name, last_name, gender, address 
FROM Patients
WHERE gender='F' OR address='Madurai';

-- Aggregate Function
-- Total number of doctors
SELECT COUNT(*) AS TotalDoctors FROM Doctors;

-- Average experience of doctors
SELECT AVG(experience_years) AS AvgExperience FROM Doctors;

-- Specialization wise doctor count
SELECT specialization, COUNT(*) AS TotalDoctors
FROM Doctors
GROUP BY specialization;

-- Maximum & Minimum experience
SELECT MAX(experience_years) AS MostExperienced, MIN(experience_years) AS LeastExperienced
FROM Doctors;

-- GROUP BY
-- Number of appointments in each status
SELECT status, COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY status
HAVING COUNT(*) > 3; 

-- Joints
-- How many doctors in each department
SELECT dept.dept_name, COUNT(d.doctor_id) AS TotalDoctors
FROM Doctors d
JOIN Departments dept ON d.department_id = dept.department_id
GROUP BY dept.dept_name
HAVING COUNT(d.doctor_id) >= 2;

-- leftout Joints
-- Show all patients and their appointments (if any)
SELECT p.patient_id, p.first_name, a.appointment_id, a.status
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
ORDER BY p.patient_id;

-- rightout joint
-- Total amount billed per patient
SELECT p.first_name, SUM(b.total_amount) AS TotalBilled
FROM Bills b
RIGHT JOIN Patients p ON b.patient_id = p.patient_id
GROUP BY p.first_name
HAVING SUM(b.total_amount) > 2000;

-- Sub Query
-- Patients who paid bills above average
SELECT p.patient_id, p.first_name, p.last_name, b.total_amount
FROM Patients p
JOIN Bills b ON p.patient_id = b.patient_id
WHERE b.total_amount > (SELECT AVG(total_amount) FROM Bills);

DROP PROCEDURE GetAllPatients;
DELIMITER $$

CREATE PROCEDURE GetAllPatients()
BEGIN
    SELECT 
        patient_id,
        first_name,
        last_name,
        gender
    FROM Patients;
END$$

DELIMITER ;

-- Call it
CALL GetAllPatients();

-- Function
DELIMITER $$

CREATE FUNCTION GetPatientFullName(pid INT)
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
    DECLARE full_name VARCHAR(100);

    SELECT CONCAT(first_name, ' ', last_name) 
    INTO full_name
    FROM Patients
    WHERE patient_id = pid;

    RETURN full_name;
END$$

DELIMITER ;
SELECT GetPatientFullName(1);

-- Create Log Table
CREATE TABLE IF NOT EXISTS DoctorLogs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT,
    log_message VARCHAR(255),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--  Create Trigger
DELIMITER $$

CREATE TRIGGER after_doctor_insert
AFTER INSERT ON Doctors
FOR EACH ROW
BEGIN
    INSERT INTO DoctorLogs (doctor_id, log_message)
    VALUES (NEW.doctor_id, 'New doctor added successfully');
END$$

DELIMITER ;
INSERT INTO Doctors (doctor_id, first_name, last_name, specialization, department_id)
VALUES (301, 'Anand', 'Raj', 'Dermatologist', 3);

SELECT * FROM DoctorLogs;








