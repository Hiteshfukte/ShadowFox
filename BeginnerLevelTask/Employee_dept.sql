-- =========================================
-- EMPLOYEE & DEPARTMENT DATABASE ASSIGNMENT
-- =========================================

-- 1. Create Department table
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

-- 2. Create Employees table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    FirstName VARCHAR(20),
    LastName VARCHAR(20),
    Gender CHAR(1),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    JoinDate DATE,
    Age INT
);

-- 3. Insert values into Department
INSERT INTO Department VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing');

-- 4. Insert values into Employees
INSERT INTO Employees VALUES
(101, 'Alice', 'Smith', 'F', 2, 75000, '2020-01-15', 30),
(102, 'Bob', 'Johnson', 'M', 2, 60000, '2019-03-10', 34),
(103, 'Carol', 'Williams', 'F', 1, 50000, '2021-06-23', 28),
(104, 'David', 'Brown', 'M', 3, 80000, '2018-11-01', 40),
(105, 'Eve', 'Davis', 'F', 4, 55000, '2022-05-12', 26);

-- 5. Arrange employees by Age in descending order
SELECT *
FROM Employees
ORDER BY Age DESC;

-- 6. Create High Paid Employees table using CTAS (Salary > 60000)
CREATE TABLE High_Paid_Employees AS
SELECT
    FirstName,
    LastName,
    Salary
FROM Employees
WHERE Salary > 60000;

-- 7. Delete employee whose EmpID = 103
DELETE FROM Employees
WHERE EmpID = 103;

-- 8. Update name of employee with EmpID = 101
UPDATE Employees
SET FirstName = 'Andrea',
    LastName = 'Jackson'
WHERE EmpID = 101;

-- 9. Delete JoinDate column from Employees table
ALTER TABLE Employees
DROP COLUMN JoinDate;
