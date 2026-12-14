-- ========================================
-- DOMAIN: Cybersecurity Incident Tracking
-- ========================================

-- -------- DDL Commads -----------

-- Creating Database
CREATE DATABASE traking_inci;

-- Use DataBase
USE traking_inci;

# Creating Table 1
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name        VARCHAR(40) NOT NULL,
    department  VARCHAR(20) NOT NULL,
    city        VARCHAR(20),
    join_date   DATE
);

# Creating Table 2
CREATE TABLE devices (
    device_id     INT PRIMARY KEY,
    employee_id   INT NOT NULL,
    device_type   VARCHAR(20),
    os            VARCHAR(20),
    antivirus     VARCHAR(10),
    purchase_date DATE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

# Creating Table 3
CREATE TABLE incidents (
    incident_id   INT PRIMARY KEY,
    device_id     INT NOT NULL,
    incident_type VARCHAR(30),
    severity      VARCHAR(10),
    reported_at   DATETIME,
    resolved_at   DATETIME,
    FOREIGN KEY (device_id) REFERENCES devices(device_id)
);

# Alter Command
ALTER TABLE incidents
    MODIFY severity VARCHAR(50);

# Creating Table 4
CREATE TABLE incident_time (id INT);

# Drop table 4
DROP TABLE incident_time ;

-- -------------DML Commands ------------

# Insert the values on Table 1 
INSERT INTO employees VALUES
(1,'Aditya Kulkarni','IT','Pune','2022-03-14'),
(2,'Meera Nair','HR','Mumbai','2021-07-01'),
(3,'Karan Malhotra','Finance','Delhi','2020-11-23'),
(4,'Sakshi Pawar','IT','Pune','2023-01-09'),
(5,'Imran Shaikh','Sales','Mumbai','2022-08-17'),
(6,'Divya Iyer','Finance','Chennai','2021-02-05'),
(7,'Nikhil Bhosale','Sales','Pune','2024-04-22'),
(8,'Ritu Agarwal','HR','Delhi','2023-09-12'),
(9,'Farhan Ali','Marketing','Hyderabad','2022-12-01'),
(10,'Tanvi Deshmukh','IT','Nagpur','2024-06-18'),
(11,'Suresh Menon','Marketing','Chennai','2020-05-30'),
(12,'Pallavi Ghosh','Finance','Kolkata','2025-01-20');

# Insert the values on Table 2
INSERT INTO devices VALUES
(101,1,'Laptop','Linux','Active','2023-02-10'),
(102,2,'Desktop','Windows','Expired','2021-07-05'),
(103,3,'Laptop','Windows','Active','2022-01-15'),
(104,4,'Laptop','macOS','Active','2023-01-12'),
(105,5,'Mobile','Android','Expired','2022-09-01'),
(106,6,'Desktop','Windows','Active','2021-03-11'),
(107,7,'Laptop','Windows','Expired','2024-04-25'),
(108,8,'Laptop','macOS','Active','2023-09-20'),
(109,9,'Mobile','iOS','Active','2024-02-14'),
(110,10,'Server','Linux','Active','2024-07-01'),
(111,11,'Laptop','Windows','Expired','2020-06-08'),
(112,12,'Desktop','Windows','Active','2025-01-25'),
(113,3,'Mobile','Android','Active','2023-05-19');

# Insert the values on Table 3
INSERT INTO incidents VALUES
(1001,102,'Malware','High','2026-01-08 09:15','2026-01-09 11:00'),
(1002,105,'Phishing','Medium','2026-01-22 14:30','2026-01-22 18:00'),
(1003,103,'Phishing','High','2026-02-05 10:00','2026-02-06 10:00'),
(1004,107,'Ransomware','Critical','2026-03-11 02:45','2026-03-14 16:00'),
(1005,110,'Unauthorized Access','Critical','2026-03-29 23:10','2026-03-30 04:00'),
(1006,111,'Malware','Medium','2026-04-17 11:20','2026-04-19 09:00'),
(1007,106,'Phishing','Low','2026-05-02 15:40','2026-05-02 16:30'),
(1008,102,'Ransomware','Critical','2026-06-19 08:05','2026-06-22 12:00'),
(1009,105,'Malware','High','2026-07-07 19:25','2026-07-08 10:00'),
(1010,113,'Phishing','Medium','2026-08-14 12:10','2026-08-14 17:45'),
(1011,107,'Malware','High','2026-09-03 09:50','2026-09-04 13:00'),
(1012,101,'Unauthorized Access','Low','2026-10-21 17:00','2026-10-21 18:15'),
(1013,111,'Data Leak','Critical','2026-11-16 13:35',NULL),
(1014,103,'Phishing','Medium','2026-12-02 10:25',NULL);

#  INSERT, UPDATE, DELETE demonstration
INSERT INTO incidents VALUES
(1015,104,'Test Alert','Low','2026-12-10 10:00',NULL);
UPDATE incidents SET resolved_at = '2026-12-10 10:30' WHERE incident_id = 1015;
DELETE FROM incidents WHERE incident_id = 1015;


-- ==========================================
-- CASE STUDY 2: Incident Response Analysis
-- ==========================================


-- Q1. List all unresolved incidents.
SELECT * 
FROM incidents 
WHERE resolved_at IS NULL;

-- Q2. Count incidents by type.
SELECT incident_type, COUNT(*) AS total
FROM incidents 
GROUP BY incident_type 
ORDER BY total DESC;

-- Q3. Show High and Critical incidents, newest first.
SELECT incident_id, incident_type, severity, reported_at
FROM incidents
WHERE severity IN ('High','Critical')
ORDER BY reported_at DESC;

-- Q4. Show High and Critical incidents with the employee's name and department.
SELECT i.incident_id, e.name, e.department,
       i.incident_type, i.severity
FROM incidents i
JOIN devices d 
   ON i.device_id = d.device_id
JOIN employees e 
   ON d.employee_id = e.employee_id
WHERE i.severity IN ('High','Critical')
ORDER BY i.incident_id;

-- Q5. Find incident types that occurred more than once on Windows devices.
SELECT i.incident_type, COUNT(*) AS total
FROM incidents i
JOIN devices d
    ON i.device_id = d.device_id
WHERE d.os = 'Windows'
GROUP BY i.incident_type
HAVING COUNT(*) > 1
ORDER BY total DESC, i.incident_type;

-- Q6. Count incidents month-wise.
SELECT MONTH(reported_at) AS month_no, COUNT(*) AS total
FROM incidents 
GROUP BY MONTH(reported_at) 
ORDER BY month_no;

-- Q7. Find the devices that had more than one incident.
SELECT device_id,
       COUNT(*) AS total_incidents
FROM incidents
GROUP BY device_id
HAVING COUNT(*) > 1
ORDER BY device_id;

-- Q8. Find employees who never had an incident.
SELECT e.name FROM employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM devices d
    JOIN incidents i 
        ON d.device_id = i.device_id
    WHERE d.employee_id = e.employee_id);

-- Q9. Find incidents on devices used by Finance employees.
SELECT incident_id, device_id, incident_type, severity
FROM incidents
WHERE device_id IN (
    SELECT device_id FROM devices
    WHERE employee_id IN (
        SELECT employee_id FROM employees
        WHERE department = 'Finance'))
ORDER BY incident_id;

-- Q10. Find the top 3 incident types.
SELECT incident_type, COUNT(*) AS total 
FROM incidents
GROUP BY incident_type
ORDER BY total DESC, incident_type
LIMIT 3;