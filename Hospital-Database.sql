CREATE TABLE Hospital(
Patient_ID INTEGER PRIMARY KEY,
Patient_Name TEXT,
Age INTEGER,
Gender TEXT,
Disease TEXT,
Doctor_Name TEXT,
Room_No INTEGER,
Admission_Date TEXT,
Discharge_Date TEXT,
Bill INTEGER
);

INSERT INTO Hospital VALUES
(101,'Aman',20,'Male','Fever','Dr. Sharma',201,'2026-07-01','2026-07-05',5000),
(102,'Riya',21,'Female','Typhoid','Dr. Gupta',202,'2026-07-02','2026-07-08',12000),
(103,'Rahul',19,'Male','Malaria','Dr. Singh',203,'2026-07-03','2026-07-07',9000),
(104,'Priya',22,'Female','Dengue','Dr. Sharma',204,'2026-07-04','2026-07-10',15000),
(105,'Arjun',20,'Male','Cold','Dr. Khan',205,'2026-07-05','2026-07-06',3000),
(106,'Sneha',21,'Female','Fracture','Dr. Verma',206,'2026-07-06','2026-07-15',25000),
(107,'Karan',23,'Male','Asthma','Dr. Khan',207,'2026-07-07','2026-07-12',11000),
(108,'Anjali',20,'Female','Migraine','Dr. Gupta',208,'2026-07-08','2026-07-10',7000),
(109,'Vikas',24,'Male','Diabetes','Dr. Singh',209,'2026-07-09','2026-07-20',18000),
(110,'Pooja',22,'Female','Fever','Dr. Sharma',210,'2026-07-10','2026-07-13',6000),
(111,'Rohit',21,'Male','Typhoid','Dr. Verma',211,'2026-07-11','2026-07-18',14000),
(112,'Neha',19,'Female','Cold','Dr. Khan',212,'2026-07-12','2026-07-14',3500),
(113,'Akash',22,'Male','Fracture','Dr. Gupta',213,'2026-07-13','2026-07-25',28000),
(114,'Simran',20,'Female','Malaria','Dr. Singh',214,'2026-07-14','2026-07-19',10000),
(115,'Mohit',23,'Male','Dengue','Dr. Sharma',215,'2026-07-15','2026-07-22',17000);

SELECT * FROM Hospital;

SELECT Patient_Name,Disease
FROM Hospital;

SELECT Patient_Name,Doctor_Name
FROM Hospital;

SELECT *
FROM Hospital
WHERE Disease='Fever';

SELECT *
FROM Hospital
WHERE Bill>10000;

SELECT *
FROM Hospital
WHERE Age BETWEEN 20 AND 22;

SELECT *
FROM Hospital
WHERE Patient_Name LIKE 'A%';

SELECT *
FROM Hospital
ORDER BY Bill DESC;

SELECT *
FROM Hospital
ORDER BY Patient_Name ASC;

SELECT COUNT(*) AS Total_Patients
FROM Hospital;

SELECT MAX(Bill) AS Highest_Bill
FROM Hospital;

SELECT MIN(Bill) AS Lowest_Bill
FROM Hospital;

SELECT AVG(Bill) AS Average_Bill
FROM Hospital;

SELECT SUM(Bill) AS Total_Bill
FROM Hospital;

SELECT Doctor_Name,COUNT(*)
FROM Hospital
GROUP BY Doctor_Name;

SELECT Disease,COUNT(*)
FROM Hospital
GROUP BY Disease;

SELECT Doctor_Name,AVG(Bill)
FROM Hospital
GROUP BY Doctor_Name;

SELECT Doctor_Name,COUNT(*)
FROM Hospital
GROUP BY Doctor_Name
HAVING COUNT(*)>2;

SELECT DISTINCT Disease
FROM Hospital;

SELECT UPPER(Patient_Name)
FROM Hospital;

SELECT LOWER(Doctor_Name)
FROM Hospital;

SELECT LENGTH(Patient_Name)
FROM Hospital;

ALTER TABLE Hospital
ADD Phone TEXT;

UPDATE Hospital
SET Phone='9876543210'
WHERE Patient_ID=101;

UPDATE Hospital
SET Bill=8000
WHERE Patient_ID=105;

DELETE FROM Hospital
WHERE Patient_ID=112;

SELECT * FROM Hospital;

CREATE VIEW High_Bill_Patients AS
SELECT Patient_ID, Patient_Name, Disease, Bill
FROM Hospital
WHERE Bill >= 15000;

SELECT * FROM High_Bill_Patients;

CREATE VIEW Fever_Patients AS
SELECT Patient_ID, Patient_Name, Doctor_Name
FROM Hospital
WHERE Disease = 'Fever';

SELECT * FROM Fever_Patients;

SELECT Patient_Name,
Bill,
ROW_NUMBER() OVER(ORDER BY Bill DESC) AS Row_No
FROM Hospital;

SELECT Patient_Name,
Bill,
RANK() OVER(ORDER BY Bill DESC) AS Rank_No
FROM Hospital;

SELECT Patient_Name,
Bill,
DENSE_RANK() OVER(ORDER BY Bill DESC) AS Dense_Rank
FROM Hospital;

SELECT Patient_Name,
Bill,
NTILE(2) OVER(ORDER BY Bill DESC) AS Group_No
FROM Hospital;

SELECT *
FROM Hospital
WHERE Bill >
(
SELECT AVG(Bill)
FROM Hospital
);

SELECT *
FROM Hospital
WHERE Bill =
(
SELECT MAX(Bill)
FROM Hospital
);

SELECT *
FROM Hospital
WHERE Bill =
(
SELECT MIN(Bill)
FROM Hospital
);

SELECT Doctor_Name,
MAX(Bill) AS Highest_Bill
FROM Hospital
GROUP BY Doctor_Name;

SELECT Doctor_Name,
MIN(Bill) AS Lowest_Bill
FROM Hospital
GROUP BY Doctor_Name;

SELECT Disease,
ROUND(AVG(Bill),2) AS Average_Bill
FROM Hospital
GROUP BY Disease;

SELECT Patient_Name,
Disease,
Bill,
CASE
WHEN Bill < 5000 THEN 'Low Bill'
WHEN Bill BETWEEN 5000 AND 15000 THEN 'Medium Bill'
ELSE 'High Bill'
END AS Bill_Category
FROM Hospital;

SELECT *
FROM Hospital
WHERE Disease IN ('Fever','Typhoid');

SELECT *
FROM Hospital
WHERE Disease NOT IN ('Cold');

SELECT Patient_Name,
Admission_Date,
Discharge_Date
FROM Hospital
ORDER BY Admission_Date;

SELECT COUNT(*) AS Total_Female
FROM Hospital
WHERE Gender='Female';

SELECT COUNT(*) AS Total_Male
FROM Hospital
WHERE Gender='Male';

SELECT Disease,
COUNT(*) AS Total_Patients
FROM Hospital
GROUP BY Disease;

SELECT Doctor_Name,
SUM(Bill) AS Total_Collected
FROM Hospital
GROUP BY Doctor_Name;

SELECT Patient_Name,
Bill
FROM Hospital
ORDER BY Bill DESC
LIMIT 5;

SELECT Patient_Name,
Bill
FROM Hospital
ORDER BY Bill ASC
LIMIT 5;

SELECT *
FROM Hospital
WHERE Bill BETWEEN 5000 AND 12000;

SELECT DISTINCT Doctor_Name
FROM Hospital;

SELECT DISTINCT Disease
FROM Hospital;

DROP VIEW Fever_Patients;

DROP VIEW High_Bill_Patients;

SELECT * FROM Hospital;