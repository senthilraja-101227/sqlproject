CREATE DATABASE PlacementDB;
USE PlacementDB;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Department VARCHAR(20),
    CGPA DECIMAL(3,2)
);
INSERT INTO Students
VALUES
(101,'Subasri','CSE',8.50),
(102,'Arun','IT',7.90),
(103,'Priya','CSE',9.10);
SELECT * FROM Students;

CREATE TABLE Companies (
    CompanyID INT PRIMARY KEY,
    CompanyName VARCHAR(50),
    MinimumCGPA DECIMAL(3,2)
);
INSERT INTO Companies
VALUES
(1,'TCS',7.00),
(2,'Infosys',7.50),
(3,'Wipro',6.50);
SELECT * FROM Companies;

CREATE TABLE Applications (
    ApplicationID INT PRIMARY KEY,
    StudentID INT,
    CompanyID INT,
    FOREIGN KEY(StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY(CompanyID) REFERENCES Companies(CompanyID)
);
INSERT INTO Applications
VALUES
(1,101,1),
(2,101,2),
(3,102,3),
(4,103,1);
SELECT * FROM Applications;
CREATE TABLE Results (
    ResultID INT PRIMARY KEY,
    ApplicationID INT,
    Status VARCHAR(20),
    FOREIGN KEY(ApplicationID)
    REFERENCES Applications(ApplicationID)
);

INSERT INTO Results
VALUES
(1,1,'Selected'),
(2,2,'Rejected'),
(3,3,'Selected'),
(4,4,'Selected');

SELECT * FROM Results;
SELECT s.StudentName,
       c.CompanyName
FROM Students s
JOIN Applications a
ON s.StudentID = a.StudentID
JOIN Companies c
ON a.CompanyID = c.CompanyID;


SELECT s.StudentName,
       c.CompanyName,
       r.Status
FROM Students s
JOIN Applications a
ON s.StudentID = a.StudentID
JOIN Companies c
ON a.CompanyID = c.CompanyID
JOIN Results r
ON a.ApplicationID = r.ApplicationID
WHERE r.Status = 'Selected';

SELECT c.CompanyName,
       COUNT(*) AS TotalApplications
FROM Companies c
JOIN Applications a
ON c.CompanyID = a.CompanyID
GROUP BY c.CompanyName;

SELECT StudentName, CGPA
FROM Students
WHERE CGPA >= 8.0;

CREATE VIEW SelectedStudents AS
SELECT s.StudentName,
       c.CompanyName
FROM Students s
JOIN Applications a
ON s.StudentID = a.StudentID
JOIN Companies c
ON a.CompanyID = c.CompanyID
JOIN Results r
ON a.ApplicationID = r.ApplicationID
WHERE r.Status='Selected';

SELECT * FROM SelectedStudents;