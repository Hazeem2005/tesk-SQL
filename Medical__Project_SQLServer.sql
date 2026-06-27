/*==========================================================
  DATABASE TABLES
==========================================================*/

CREATE TABLE PharmCompany
(
    CompanyName VARCHAR(100) PRIMARY KEY,
    Address VARCHAR(200),
    Phone VARCHAR(20)
);

CREATE TABLE Doctor
(
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    Specialty VARCHAR(100),
    YearsExperience INT
);

CREATE TABLE Patient
(
    UR_Number INT PRIMARY KEY,
    Name VARCHAR(100),
    Address VARCHAR(200),
    Age INT,
    Email VARCHAR(100),
    Phone VARCHAR(20),
    Medicare VARCHAR(50),
    DoctorID INT,
    CONSTRAINT FK_Patient_Doctor FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

CREATE TABLE Drug
(
    DrugID INT PRIMARY KEY,
    TradeName VARCHAR(100),
    Strength VARCHAR(50),
    CompanyName VARCHAR(100),
    CONSTRAINT FK_Drug_Company FOREIGN KEY (CompanyName)
        REFERENCES PharmCompany(CompanyName) ON DELETE CASCADE
);

CREATE TABLE Prescription
(
    PrescriptionID INT PRIMARY KEY,
    UR_Number INT,
    DoctorID INT,
    DrugID INT,
    PrescriptionDate DATE,
    Quantity INT,
    CONSTRAINT FK_Prescription_Patient FOREIGN KEY (UR_Number) REFERENCES Patient(UR_Number),
    CONSTRAINT FK_Prescription_Doctor FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
    CONSTRAINT FK_Prescription_Drug FOREIGN KEY (DrugID) REFERENCES Drug(DrugID)
);

/* INSERT DATA */

INSERT INTO PharmCompany VALUES
('Pfizer','235 East 42nd St, New York','0211111111'),
('Novartis','250 Water St, New York','0222222222'),
('AstraZeneca','1 Medimmune Way, Maryland','0233333333');

INSERT INTO Doctor VALUES
(1,'Dr. Ahmed Hassan','ahmed@gmail.com','0411111111','Cardiology',8),
(2,'Dr. Mohamed Ali','mohamed@gmail.com','0422222222','Dermatology',3),
(3,'Dr. Mahmoud Salah','mahmoud@gmail.com','0433333333','Oncology',10),
(4,'Dr. Youssef Adel','youssef@gmail.com','0444444444','Cardiology',6),
(5,'Dr. Omar Hossam','omar@gmail.com','0455555555','Neurology',2),
(6,'Dr. Mostafa Gamal','mostafa@gmail.com','0466666666','Dermatology',7);

INSERT INTO Patient VALUES
(1001,'Ahmed Mohamed','Cairo',28,'ahmed1@gmail.com','0411000001','MC001',1),
(1002,'Mohamed Hassan','Giza',35,'mohamed@gmail.com','0411000002','MC002',1),
(1003,'Mahmoud Ali','Alexandria',22,NULL,'0411000003',NULL,2),
(1004,'Youssef Ibrahim','Mansoura',25,'youssef@gmail.com','0411000004','MC004',2),
(1005,'Omar Ahmed','Tanta',19,NULL,'0411000005','MC005',3),
(1006,'Mostafa Salah','Zagazig',45,'mostafa@gmail.com','0411000006','MC006',3),
(1007,'Karim Tarek','Ismailia',30,'karim@gmail.com','0411000007',NULL,4),
(1008,'Ahmed Samir','Port Said',25,NULL,'0411000008','MC008',4),
(1009,'Ali Mahmoud','Aswan',18,'ali@gmail.com','0411000009','MC009',5),
(1010,'Mina Nabil','Luxor',55,'mina@gmail.com','0411000010','MC010',6);

INSERT INTO Drug VALUES
(1,'Panadol','500mg','Pfizer'),
(2,'Amoxil','250mg','Pfizer'),
(3,'Lipitor','10mg','Novartis'),
(4,'Voltaren','75mg','AstraZeneca'),
(5,'Nexium','20mg','AstraZeneca');

INSERT INTO Prescription VALUES
(1,1001,1,1,'2024-01-10',2),
(2,1002,1,3,'2024-01-15',1),
(3,1003,2,2,'2024-02-01',3),
(4,1005,3,4,'2024-02-10',2),
(5,1006,3,5,'2024-02-20',1),
(6,1007,4,1,'2024-03-01',4),
(7,1009,5,2,'2024-03-15',2),
(8,1010,6,3,'2024-03-20',1);

/* QUERIES */
SELECT * FROM Doctor;
SELECT * FROM Patient ORDER BY Age;
SELECT * FROM Patient ORDER BY UR_Number OFFSET 4 ROWS FETCH NEXT 10 ROWS ONLY;
SELECT TOP 5 * FROM Doctor;
SELECT DISTINCT Address FROM Patient;
SELECT * FROM Patient WHERE Age=25;
SELECT * FROM Patient WHERE Email IS NULL;
SELECT * FROM Doctor WHERE YearsExperience>5 AND Specialty='Cardiology';
SELECT * FROM Doctor WHERE Specialty IN ('Dermatology','Oncology');
SELECT * FROM Patient WHERE Age BETWEEN 18 AND 30;
SELECT * FROM Doctor WHERE Name LIKE 'Dr.%';
SELECT Name AS DoctorName,Email AS DoctorEmail FROM Doctor;
SELECT p.PrescriptionID,p.PrescriptionDate,p.Quantity,pt.Name AS PatientName
FROM Prescription p JOIN Patient pt ON p.UR_Number=pt.UR_Number;
SELECT Address AS City,COUNT(*) AS PatientCount FROM Patient GROUP BY Address;
SELECT Address AS City,COUNT(*) AS PatientCount FROM Patient GROUP BY Address HAVING COUNT(*)>3;
SELECT * FROM Patient pt WHERE EXISTS(SELECT 1 FROM Prescription p WHERE p.UR_Number=pt.UR_Number);
SELECT Name,'Doctor' AS Role FROM Doctor UNION SELECT Name,'Patient' FROM Patient;

INSERT INTO Doctor VALUES(101,'Dr. Tarek Fathy','tarek@gmail.com','01014145662','Cardiology',8);
INSERT INTO Patient VALUES
(1011,'Hossam Adel','Cairo',28,'hossam@gmail.com','0411111111','MC011',1),
(1012,'Islam Nasser','Giza',35,'islam@gmail.com','0422222222','MC012',1),
(1013,'Amr Khaled','Alexandria',22,NULL,'0433333333',NULL,2);

UPDATE Doctor SET Phone='0499999999' WHERE DoctorID=1;
UPDATE pt SET Address='Cairo' FROM Patient pt JOIN Prescription p ON pt.UR_Number=p.UR_Number WHERE p.DoctorID=1;
DELETE FROM Patient WHERE UR_Number=1013;

BEGIN TRANSACTION;
INSERT INTO Doctor VALUES(102,'Dr. Sherif Adel','sherif@gmail.com','0455555555','Oncology',12);
INSERT INTO Patient VALUES(1014,'Wael Ibrahim','Mansoura',45,'wael@gmail.com','0466666666','MC014',102);
IF @@ERROR<>0
 ROLLBACK TRANSACTION;
ELSE
 COMMIT TRANSACTION;
