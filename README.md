# 🚨 Incident Response Analysis

A SQL-based case study using MySQL to track cybersecurity incidents, their severity and their resolution status.

## 📌 Project Overview
  - This project studies cybersecurity incidents on a company's laptops, desktops, mobiles and server.
  - It shows which incidents are still open, which are serious, who is affected and where problems repeat.

## 🎯 Project Objectives
  - Record each incident with its type, severity, reported time and resolved time.
  - List unresolved, High and Critical incidents.
  - Link incidents to employees and departments.
  - Summarise incidents by type and month.
  - Find repeat devices and employees with no incidents.

## 🛠️ Skills & Tools Used
  - SQL (MySQL)
  - DDL and DML Commands
  - Joins
  - GROUP BY and HAVING
  - Subqueries, NOT EXISTS and LIMIT

## 📂 Dataset Information
  - Database Name: traking_inci
  - Tables: employees, devices, incidents
  - Records: 12 employees, 13 devices, 14 incidents
  - Relationship: One employee can own many devices, and one device can have many incidents.
  - Schema :

       <img width="700" height="232" alt="image" src="https://github.com/user-attachments/assets/5e478ba9-ed03-4e74-8c22-6ac6ef1a322b" />

## 🔍 Project Workflow
### 1️⃣ Database Design
  - Planned three tables: employees, devices and incidents.
  - Connected the tables using primary keys and foreign keys.
### 2️⃣ Database and Table Creation
  - Created the database and its tables using CREATE.
  - Used ALTER to change a column and DROP to remove a temporary table.
### 3️⃣ Data Insertion and Manipulation
   - Added employee, device and incident records using INSERT.
  - Practised UPDATE and DELETE on a test incident.
### 4️⃣ Data Analysis
   - Filtered open and serious incidents using WHERE.
  - Combined tables using JOIN.
  - Counted records using GROUP BY and HAVING.
  - Used subqueries, NOT EXISTS and LIMIT.
### 5️⃣ Results and Insights
   - Reviewed the query outputs. 
   - Summarised the main security risks.

## 🖼️ Output
The full SQL code is in case_study_2.sql

  1. Unresolved Incidents

<img width="688" height="88" alt="image" src="https://github.com/user-attachments/assets/1b3711c7-280e-4548-abb3-ed6a8f71b5f3" />


  2. Incidents by Type

<img width="236" height="175" alt="image" src="https://github.com/user-attachments/assets/3bac506c-d36d-49f2-9c8e-e2fd4e9c7d6c" />



  3. High and Critical Incidents

<img width="627" height="262" alt="image" src="https://github.com/user-attachments/assets/7a92f22d-9fa6-4bc0-ad1a-6e0d02ab9f3f" />


  4. Devices with Repeat Incidents

<img width="237" height="175" alt="image" src="https://github.com/user-attachments/assets/13d9426f-e1ca-49be-8535-1c2337c86312" />


## 📂 Project Structure
``` text
Incident-Response-Analysis/
├── case_study_2.sql
├── Case_Study_2_Documentation.pdf
└── README.md
```

## 📊 Key Insights
  1. 12 of the 14 incidents are resolved and 2 are still open.
  2. Phishing is the most common type, with 5 incidents.
  3. 8 incidents are High or Critical.
  4. 5 devices had more than one incident.
  5. 4 employees never had an incident.

## 📚 Learning Outcomes

Through this case study, I gained practical experience in:

  -  Designing relational database schemas.
  -  Creating tables with primary and foreign key constraints.
  -  Performing database operations using DDL and DML commands.
  -  Writing SQL queries using joins and aggregate functions.
  -  Working with subqueries, NOT EXISTS and HAVING.

## 🔮 Future Scope

The case study can be extended with additional functionality, such as:

  -  Real-time incident reporting.
  -  Automatic alerts for Critical incidents.
  -  Response time analysis for resolved incidents.
  -  A dashboard for monthly incident reports.


## ✅ Conclusion

This project used SQL to study incident response data. The team should first close the Critical data leak, check the repeat devices and give staff phishing awareness training.

## 👨‍💻 Author

**Yash Virkhare**
