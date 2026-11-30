
--- Healthcare Patient Management & Billing System ----


CREATE TABLE Patients_p (
    PatientID number PRIMARY KEY,
    FirstName VARCHAR2(50),
    LastName VARCHAR2(50),
    DateOfBirth DATE,
    Gender VARCHAR2(10),
    City VARCHAR2(50)
);

CREATE TABLE Admissions_a (
    AdmissionID      INT PRIMARY KEY,
    PatientID        INT,
    AdmissionDate    DATE,
    DischargeDate    DATE,
    PrimaryDiagnosis VARCHAR2(100),
    AdmissionType    VARCHAR2(20),  
    FacilityName     VARCHAR2(50),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
);

CREATE TABLE Bills_b (
    BillID         INT PRIMARY KEY,
    AdmissionID    INT,
    TotalCharge    NUMBER(10,2),
    InsurancePayer VARCHAR2(50),
    ClaimStatus    VARCHAR2(20),    
    PaymentDate    DATE,
    FOREIGN KEY (AdmissionID) REFERENCES Admissions(AdmissionID)
);


select * from Patients_p;

INSERT INTO Patients_p VALUES (1,  'Arjun',    'Kumar',    DATE '1985-03-12', 'Male',   'Chennai');
INSERT INTO Patients_p VALUES (2,  'Priya',    'Sharma',   DATE '1992-07-25', 'Female', 'Mumbai');
INSERT INTO Patients_p VALUES (3,  'Rahul',    'Verma',    DATE '1958-11-02', 'Male',   'Delhi');
INSERT INTO Patients_p VALUES (4,  'Anita',    'Desai',    DATE '1970-01-18', 'Female', 'Pune');
INSERT INTO Patients_p VALUES (5,  'Mohammed', 'Iqbal',    DATE '1949-09-30', 'Male',   'Hyderabad');
INSERT INTO Patients_p VALUES (6,  'Kavya',    'Nair',     DATE '2001-05-14', 'Female', 'Kochi');
INSERT INTO Patients_p VALUES (7,  'Suresh',   'Reddy',    DATE '1965-12-08', 'Male',   'Chennai');
INSERT INTO Patients_p VALUES (8,  'Meena',    'Iyer',     DATE '1978-04-21', 'Female', 'Chennai');
INSERT INTO Patients_p VALUES (9,  'Vikram',   'Singh',    DATE '1990-08-09', 'Male',   'Delhi');
INSERT INTO Patients_p VALUES (10, 'Lakshmi',  'Pillai',   DATE '1955-02-27', 'Female', 'Kochi');
INSERT INTO Patients_p VALUES (11, 'Rohan',    'Mehta',    DATE '2010-06-15', 'Male',   'Mumbai');
INSERT INTO Patients_p VALUES (12, 'Divya',    'Krishnan', DATE '1988-10-03', 'Female', 'Hyderabad');

INSERT INTO Admissions_a VALUES (101, 1,  DATE '2024-01-05', DATE '2024-01-09', 'Appendicitis', 'Emergency', 'Apollo Chennai');
INSERT INTO Admissions_a VALUES (102, 2,  DATE '2024-01-12', DATE '2024-01-15', 'Childbirth', 'Elective',  'Lilavati Mumbai');
INSERT INTO Admissions_a VALUES (103, 3,  DATE '2024-02-01', DATE '2024-02-10', 'Heart Failure','Emergency', 'AIIMS Delhi');
INSERT INTO Admissions_a VALUES (104, 3,  DATE '2024-02-25', DATE '2024-03-04', 'Heart Failure','Urgent',    'AIIMS Delhi');
INSERT INTO Admissions_a VALUES (105, 4,  DATE '2024-03-10', DATE '2024-03-15', 'Knee Replacement','Elective',  'Ruby Hall Pune');
INSERT INTO Admissions_a VALUES (106, 5,  DATE '2024-03-20', DATE '2024-04-02', 'Pneumonia','Emergency', 'Apollo Hyderabad');
INSERT INTO Admissions_a VALUES (107, 6,  DATE '2024-04-05', DATE '2024-04-07', 'Dengue Fever','Urgent',    'Amrita Kochi');
INSERT INTO Admissions_a VALUES (108, 7,  DATE '2024-04-18', DATE '2024-04-25', 'Diabetes Complications','Emergency', 'Apollo Chennai');
INSERT INTO Admissions_a VALUES (109, 8,  DATE '2024-05-02', DATE '2024-05-04', 'Cataract Surgery','Elective',  'Apollo Chennai');
INSERT INTO Admissions_a VALUES (110, 9,  DATE '2024-05-15', DATE '2024-05-18', 'Fracture','Emergency', 'AIIMS Delhi');
INSERT INTO Admissions_a VALUES (111, 10, DATE '2024-06-01', DATE '2024-06-10', 'Stroke', 'Emergency', 'Amrita Kochi');
INSERT INTO Admissions_a VALUES (112, 5,  DATE '2024-06-20', DATE '2024-06-30', 'Pneumonia', 'Urgent',    'Apollo Hyderabad');
INSERT INTO Admissions_a VALUES (113, 11, DATE '2024-07-08', DATE '2024-07-10', 'Asthma', 'Urgent',    'Lilavati Mumbai');
INSERT INTO Admissions_a VALUES (114, 1,  DATE '2024-08-14', DATE '2024-08-16', 'Hernia', 'Elective',  'Apollo Chennai');
INSERT INTO Admissions_a VALUES (115, 7,  DATE '2024-09-03', DATE '2024-09-12', 'Diabetes Complications','Emergency', 'Apollo Chennai');
INSERT INTO Admissions_a VALUES (116, 2,  DATE '2024-09-20', NULL,              'Viral Fever','Urgent',    'Lilavati Mumbai');

INSERT INTO Bills_b VALUES (1001, 101,  45000, 'Star Health', 'Approved', DATE '2024-02-10');
INSERT INTO Bills_b VALUES (1002, 102,  60000, 'HDFC Ergo','Approved', DATE '2024-02-05');
INSERT INTO Bills_b VALUES (1003, 103, 185000, 'Star Health','Approved', DATE '2024-03-05');
INSERT INTO Bills_b VALUES (1004, 104, 210000, 'Star Health','Denied',   NULL);
INSERT INTO Bills_b VALUES (1005, 105, 320000, 'ICICI Lombard','Approved', DATE '2024-04-20');
INSERT INTO Bills_b VALUES (1006, 106, 150000, 'New India Assurance', 'Approved', DATE '2024-04-25');
INSERT INTO Bills_b VALUES (1007, 107,  28000, 'HDFC Ergo','Approved', DATE '2024-04-20');
INSERT INTO Bills_b VALUES (1008, 108, 125000, 'Star Health','Pending',  NULL);
INSERT INTO Bills_b VALUES (1009, 109,  40000, 'ICICI Lombard','Approved', DATE '2024-05-20');
INSERT INTO Bills_b VALUES (1010, 110,  95000, 'New India Assurance', 'Denied',   NULL);
INSERT INTO Bills_b VALUES (1011, 111, 275000, 'Star Health','Approved', DATE '2024-07-01');
INSERT INTO Bills_b VALUES (1012, 112, 165000, 'New India Assurance', 'Pending',  NULL);
INSERT INTO Bills_b VALUES (1013, 113,  22000, 'HDFC Ergo','Approved', DATE '2024-07-25');
INSERT INTO Bills_b VALUES (1014, 114,  55000, 'ICICI Lombard','Approved', DATE '2024-09-01');
INSERT INTO Bills_b VALUES (1015, 115, 190000, 'Star Health','Pending',  NULL);

COMMIT;



-- TASK 1: Patient list with current age (Patient demographics report)

SELECT PatientID,
       FirstName || ' ' || LastName AS PatientName,
       Gender, City,
       TRUNC(MONTHS_BETWEEN(SYSDATE, DateOfBirth) / 12) AS Age
FROM   Patients_p
ORDER  BY Age DESC;

-- TASK 2: Length of stay (LOS) for every completed admission

SELECT a.AdmissionID,
       p.FirstName || ' ' || p.LastName AS PatientName,
       a.PrimaryDiagnosis,
       a.DischargeDate - a.AdmissionDate AS LengthOfStayDays
FROM   Admissions_a a
JOIN   Patients p ON p.PatientID = a.PatientID
WHERE  a.DischargeDate IS NOT NULL
ORDER  BY LengthOfStayDays DESC;

-- TASK 3: Currently admitted patients (no discharge date yet)

SELECT p.PatientID,
       p.FirstName || ' ' || p.LastName AS PatientName,
       a.AdmissionDate, a.PrimaryDiagnosis, a.FacilityName,
       TRUNC(SYSDATE - a.AdmissionDate) AS DaysAdmitted
FROM   Admissions_a a
JOIN   Patients_p p ON p.PatientID = a.PatientID
WHERE  a.DischargeDate IS NULL;

-- TASK 4: Revenue summary by facility (total, average, bill count)

SELECT a.FacilityName,
       COUNT(b.BillID)  AS TotalBills,
       SUM(b.TotalCharge)  AS TotalRevenue,
       ROUND(AVG(b.TotalCharge), 2)   AS AvgCharge
FROM   Admissions_a a
JOIN   Bills_b b ON b.AdmissionID = a.AdmissionID
GROUP  BY a.FacilityName
ORDER  BY TotalRevenue DESC;

-- TASK 5: Claim denial rate (%) by insurance payer

SELECT InsurancePayer,
       COUNT(*) AS TotalClaims,
       SUM(CASE WHEN ClaimStatus = 'Denied' THEN 1 ELSE 0 END) AS DeniedClaims,
       ROUND(100 * SUM(CASE WHEN ClaimStatus = 'Denied' THEN 1 ELSE 0 END) / COUNT(*), 2) AS DenialRatePct
FROM   Bills_b
GROUP  BY InsurancePayer
ORDER  BY DenialRatePct DESC;

-- TASK 6: 30-day readmissions (same patient returns within 30 days of discharge)

SELECT PatientID, AdmissionID, PrimaryDiagnosis, AdmissionDate,
       PrevDischarge,
       AdmissionDate - PrevDischarge AS DaysSinceLastDischarge
FROM (
    SELECT a.*,
           LAG(DischargeDate) OVER (PARTITION BY PatientID ORDER BY AdmissionDate) AS PrevDischarge
    FROM   Admissions_a a
)
WHERE PrevDischarge IS NOT NULL
  AND AdmissionDate - PrevDischarge <= 30;

-- TASK 7: Top 3 most expensive diagnoses by total billing

SELECT a.PrimaryDiagnosis,
       SUM(b.TotalCharge) AS TotalBilled
FROM   Admissions_a a
JOIN   Bills b ON b.AdmissionID = a.AdmissionID
GROUP  BY a.PrimaryDiagnosis
ORDER  BY TotalBilled DESC
FETCH FIRST 3 ROWS ONLY;

-- TASK 8: Patients who have never been admitted (LEFT JOIN + NULL check)

SELECT p.PatientID, p.FirstName, p.LastName, p.City
FROM   Patients_p p
LEFT   JOIN Admissions_a a ON a.PatientID = p.PatientID
WHERE  a.AdmissionID IS NULL;

-- TASK 9: Patients with more than one admission (frequent visitors)

SELECT p.PatientID,
       p.FirstName || ' ' || p.LastName AS PatientName,
       COUNT(a.AdmissionID) AS TotalAdmissions
FROM   Patients p
JOIN   Admissions a ON a.PatientID = p.PatientID
GROUP  BY p.PatientID, p.FirstName, p.LastName
HAVING COUNT(a.AdmissionID) > 1
ORDER  BY TotalAdmissions DESC;

-- TASK 10: Monthly admission trend

SELECT TO_CHAR(AdmissionDate, 'YYYY-MM') AS AdmissionMonth,
       COUNT(*) AS TotalAdmissions
FROM   Admissions
GROUP  BY TO_CHAR(AdmissionDate, 'YYYY-MM')
ORDER  BY AdmissionMonth;

-- TASK 11: Age-group analysis with average bill (CASE expression)

SELECT CASE
           WHEN age < 18 THEN 'Child (<18)'
           WHEN age BETWEEN 18 AND 40 THEN 'Young Adult (18-40)'
           WHEN age BETWEEN 41 AND 60 THEN 'Middle Age (41-60)'
           ELSE 'Senior (60+)'
       END AS AgeGroup,
       COUNT(*)                   AS Bills,
       ROUND(AVG(TotalCharge), 2) AS AvgBill
FROM (
    SELECT TRUNC(MONTHS_BETWEEN(a.AdmissionDate, p.DateOfBirth) / 12) AS age,
           b.TotalCharge
    FROM   Patients p
    JOIN   Admissions a ON a.PatientID = p.PatientID
    JOIN   Bills b      ON b.AdmissionID = a.AdmissionID
)
GROUP  BY CASE
           WHEN age < 18 THEN 'Child (<18)'
           WHEN age BETWEEN 18 AND 40 THEN 'Young Adult (18-40)'
           WHEN age BETWEEN 41 AND 60 THEN 'Middle Age (41-60)'
           ELSE 'Senior (60+)'
       END
ORDER  BY AvgBill DESC;

-- TASK 12: Rank patients by total billing (window function)

SELECT p.PatientID,
       p.FirstName || ' ' || p.LastName AS PatientName,
       SUM(b.TotalCharge) AS TotalBilled,
       DENSE_RANK() OVER (ORDER BY SUM(b.TotalCharge) DESC) AS BillingRank
FROM   Patients p
JOIN   Admissions a ON a.PatientID = p.PatientID
JOIN   Bills b      ON b.AdmissionID = a.AdmissionID
GROUP  BY p.PatientID, p.FirstName, p.LastName;

-- TASK 13: Average length of stay by admission type

SELECT AdmissionType,
COUNT(*) AS Admissions,
       ROUND(AVG(DischargeDate - AdmissionDate), 1) AS AvgLOSDays
FROM   Admissions
WHERE  DischargeDate IS NOT NULL
GROUP  BY AdmissionType
ORDER  BY AvgLOSDays DESC;

-- TASK 14: Pending claims aging report (days since discharge, unpaid)

SELECT b.BillID, b.InsurancePayer, b.TotalCharge,
       a.DischargeDate,
       TRUNC(SYSDATE - a.DischargeDate) AS DaysOutstanding
FROM   Bills b
JOIN   Admissions a ON a.AdmissionID = b.AdmissionID
WHERE  b.ClaimStatus = 'Pending'
ORDER  BY DaysOutstanding DESC;

-- TASK 15: Admissions that have no bill generated yet

SELECT a.AdmissionID, a.PatientID, a.PrimaryDiagnosis, a.AdmissionDate
FROM   Admissions a
WHERE  NOT EXISTS (SELECT 1 FROM Bills b WHERE b.AdmissionID = a.AdmissionID);

-- TASK 16 (DML): Re-submit denied claims by moving them back to Pending

UPDATE Bills
SET    ClaimStatus = 'Pending'
WHERE  ClaimStatus = 'Denied';
COMMIT;

-- TASK 17 (View): Reusable full-detail view for reporting

CREATE OR REPLACE VIEW vw_patient_billing AS
SELECT p.PatientID,
       p.FirstName || ' ' || p.LastName AS PatientName,
       p.City, a.AdmissionID, a.PrimaryDiagnosis, a.AdmissionType,
       a.FacilityName, b.TotalCharge, b.InsurancePayer, b.ClaimStatus
FROM   Patients p
JOIN   Admissions a ON a.PatientID = p.PatientID
LEFT   JOIN Bills b ON b.AdmissionID = a.AdmissionID;

SELECT * FROM vw_patient_billing WHERE City = 'Chennai';