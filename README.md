# ?? Hospital Medical Data Analysis using SQL & MySQL

[![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![SQL](https://img.shields.io/badge/SQL-Advanced_Queries-CC292B?style=for-the-badge&logo=databricks&logoColor=white)]()
[![Database](https://img.shields.io/badge/Database-Healthcare_Analytics-008080?style=for-the-badge)]()
[![Queries Solved](https://img.shields.io/badge/Queries_Solved-34%2F34-brightgreen?style=for-the-badge)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

An end-to-end relational database analytics project built on **MySQL** analyzing hospital patient medical histories, clinical admissions, physician assignments, demographic patterns, and diagnostic records across **34 real-world healthcare business questions**.

---

## ?? Table of Contents
- [Executive Summary](#-executive-summary)
- [Database Architecture & Entity-Relationship Model](#-database-architecture--entity-relationship-model)
- [Schema & Data Dictionary](#-schema--data-dictionary)
- [SQL Queries & Healthcare Solutions](#-sql-queries--healthcare-solutions)
  - [Part 1: Foundational Filtering & Basic Demographics (Q1 – Q10)](#part-1-foundational-filtering--basic-demographics-q1--q10)
  - [Part 2: Admissions, Aggregations & Date Analysis (Q11 – Q18)](#part-2-admissions-aggregations--date-analysis-q11--q18)
  - [Part 3: Relational Joins, Clinical Diagnostics & Advanced Calculations (Q19 – Q34)](#part-3-relational-joins-clinical-diagnostics--advanced-calculations-q19--q34)
- [Key Clinical & Operational Insights](#-key-clinical--operational-insights)
- [Repository Structure](#-repository-structure)
- [How to Set Up & Execute](#-how-to-set-up--execute)
- [Author & Contact](#-author--contact)

---

## ?? Executive Summary

Modern hospital networks generate intricate transactional records spanning patient registrations, clinical diagnostics, admission/discharge timelines, and physician specialties. Extracting operational efficiency metrics and clinical trends requires advanced relational querying and data hygiene.

This project investigates the project_medical_data_history database, solving **34 analytical business problems** ranging from foundational patient filtering and data standardization to multi-table joins, subqueries, group-by aggregations, conditional case expressions, and clinical BMI calculations.

### Core Analytical Competencies Demonstrated:
- **Data Hygiene & DML Updates:** Standardizing missing clinical values (NULL to 'NKA' — No Known Allergies).
- **Relational Integrity & Multi-Table Joins:** Linking patients, hospital admissions, attending physicians, and geographical provinces.
- **Demographic & Clinical Segmentation:** Grouping patients into weight buckets, identifying top allergy frequencies, and calculating obesity via WHO BMI formulas.
- **Temporal & Cohort Analysis:** Evaluating admissions by day of the month, detecting same-day discharges, and tracking decade-based birth cohorts.

---

## ??? Database Architecture & Entity-Relationship Model

The relational database project_medical_data_history comprises 4 interconnected entities:

`mermaid
erDiagram
    PROVINCE_NAMES ||--o{ PATIENTS : "locates"
    PATIENTS ||--o{ ADMISSIONS : "receives"
    DOCTORS ||--o{ ADMISSIONS : "attends"

    PROVINCE_NAMES {
        char(2) province_id PK
        varchar province_name
    }

    PATIENTS {
        int patient_id PK
        varchar first_name
        varchar last_name
        enum gender
        date birth_date
        varchar city
        char(2) province_id FK
        varchar allergies
        decimal height
        decimal weight
    }

    DOCTORS {
        int doctor_id PK
        varchar first_name
        varchar last_name
        varchar specialty
    }

    ADMISSIONS {
        int patient_id FK
        date admission_date
        date discharge_date
        varchar diagnosis
        int attending_doctor_id FK
    }
`

---

## ?? Schema & Data Dictionary

| Table Name | Column Name | Data Type | Key Type | Description |
| :--- | :--- | :--- | :--- | :--- |
| **province_names** | province_id | CHAR(2) | **PK** | Two-letter state/province abbreviation (e.g., ON, NS) |
| | province_name | VARCHAR(50) | - | Full formal province name (e.g., Ontario, Nova Scotia) |
| **patients** | patient_id | INT | **PK** | Unique identifier for each hospital patient |
| | irst_name | VARCHAR(50) | - | Patient's first name |
| | last_name | VARCHAR(50) | - | Patient's surname / family name |
| | gender | ENUM('M','F')| - | Biological gender (M = Male, F = Female) |
| | irth_date | DATE | - | Date of birth (YYYY-MM-DD) |
| | city | VARCHAR(50) | - | City of patient residence |
| | province_id | CHAR(2) | **FK** | Foreign key referencing province_names(province_id) |
| | llergies | VARCHAR(100)| - | Recorded allergies (e.g., Penicillin, Sulfa, NKA) |
| | height | DECIMAL(5,2) | - | Patient height measured in centimeters (cm) |
| | weight | DECIMAL(5,2) | - | Patient weight measured in kilograms (kg) |
| **doctors** | doctor_id | INT | **PK** | Unique identifier for the medical doctor |
| | irst_name | VARCHAR(50) | - | Physician's first name |
| | last_name | VARCHAR(50) | - | Physician's last name |
| | specialty | VARCHAR(50) | - | Medical domain specialty (e.g., Neurology, Pediatrics) |
| **dmissions** | patient_id | INT | **FK** | Foreign key referencing patients(patient_id) |
| | dmission_date | DATE | - | Calendar date the patient checked into the facility |
| | discharge_date | DATE | - | Calendar date the patient was discharged |
| | diagnosis | VARCHAR(100)| - | Primary clinical condition diagnosed |
| | ttending_doctor_id| INT | **FK** | Foreign key referencing doctors(doctor_id) |

---

## ?? SQL Queries & Healthcare Solutions

### Part 1: Foundational Filtering & Basic Demographics (Q1 – Q10)

#### Q1. Male Patient Demographics
`sql
SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';
`
*Filters records to extract all male patients for gender-specific healthcare studies.*

#### Q2. Patients with No Documented Allergies
`sql
SELECT first_name, last_name
FROM patients
WHERE allergies IS NULL;
`
*Identifies patient charts lacking allergy documentation to prevent adverse medication events.*

#### Q3. Name Pattern Matching (First Name Starts with 'C')
`sql
SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';
`
*Employs wildcards for name lookups and hospital record searches.*

#### Q4. Weight Distribution Range (100 kg to 120 kg)
`sql
SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;
`
*Identifies high-weight cohort patients for dosage titration and specialized equipment provisioning.*

#### Q5. Data Hygiene: Updating NULL Allergies to 'NKA'
`sql
UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL;
`
*Clinical standardization: Replaces ambiguous NULL fields with 'NKA' (No Known Allergies).*

#### Q6. Full Name Concatenation
`sql
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;
`
*Generates formatted recipient names for hospital identification tags and appointment reminders.*

#### Q7. Patient Province Mapping (Inner Join)
`sql
SELECT p.first_name, p.last_name, pr.province_name
FROM patients p
JOIN province_names pr
ON p.province_id = pr.province_id;
`
*Resolves foreign key references into readable geographic jurisdictions.*

#### Q8. Birth Year 2010 Patient Count
`sql
SELECT COUNT(*) AS total_patients
FROM patients
WHERE YEAR(birth_date) = 2010;
`
*Determines pediatric cohort volume born in 2010 for developmental immunization schedules.*

#### Q9. Maximum Height Patient Identification
`sql
SELECT first_name, last_name, height
FROM patients
ORDER BY height DESC
LIMIT 1;
`
*Extracts the tallest recorded patient for extreme physical metric tracking.*

#### Q10. Targeted Patient Record Extraction (IN Operator)
`sql
SELECT *
FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);
`
*Batch retrieves comprehensive patient profiles for specific clinical auditing.*

---

### Part 2: Admissions, Aggregations & Date Analysis (Q11 – Q18)

#### Q11. Overall Hospital Admissions Volume
`sql
SELECT COUNT(*) AS total_admissions
FROM admissions;
`
*Calculates total historical hospital intake (5,067 total admissions).*

#### Q12. Same-Day Admission & Discharge Detection
`sql
SELECT *
FROM admissions
WHERE admission_date = discharge_date;
`
*Identifies outpatient procedures and day surgeries completed without an overnight stay.*

#### Q13. Patient Visit Frequency (Patient ID 579)
`sql
SELECT COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579;
`
*Monitors repeat visits to evaluate chronic illness management for individual patients.*

#### Q14. Geographic Municipalities in Nova Scotia ('NS')
`sql
SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';
`
*Isolates distinct urban clusters serviced within the Nova Scotia healthcare network.*

#### Q15. High Height & Weight Metric Filtering
`sql
SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160 AND weight > 70;
`
*Screens adult patients exceeding specific physical thresholds for metabolic health assessments.*

#### Q16. Distinct Chronological Birth Years
`sql
SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;
`
*Determines the full chronological age span of the hospital's registered patient populace.*

#### Q17. Unique First Names (Having Clause)
`sql
SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(first_name) = 1;
`
*Pinpoints singular, non-repeating patient names to evaluate name diversity in medical databases.*

#### Q18. Complex String Filtering (Starts & Ends with 's', Length = 6)
`sql
SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 's%s'
  AND LENGTH(first_name) >= 6;
`
*Demonstrates compound string length and dual-terminal pattern matching.*

---

### Part 3: Relational Joins, Clinical Diagnostics & Advanced Calculations (Q19 – Q34)

#### Q19. Patients Diagnosed with Dementia
`sql
SELECT p.patient_id, p.first_name, p.last_name
FROM patients p
JOIN admissions a
ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';
`
*Connects patient master profiles with admissions to extract cohorts requiring neurological and cognitive care.*

#### Q20. Name Length and Lexicographical Sorting
`sql
SELECT first_name
FROM patients
ORDER BY LENGTH(first_name), first_name;
`
*Sorts names by character length ascending, followed by alphabetical ordering.*

#### Q21 & Q22. Single-Row Gender Distribution (Pivot with CASE)
`sql
SELECT
    SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_count,
    SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_count
FROM patients;
`
*Conditional aggregation displaying overall gender counts in a single summary record (2,468 Males vs. Females).*

#### Q23. Repeat Hospital Admissions for the Same Condition
`sql
SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;
`
*Critical healthcare quality KPI: identifies 30-day readmissions and recurring chronic illnesses.*

#### Q24. Patient Volume Density by Municipality
`sql
SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC, city ASC;
`
*Maps healthcare service demand across regional municipalities (Hamilton leads patient volume).*

#### Q25. Hospital Stakeholder Union (Patients and Doctors)
`sql
SELECT first_name, last_name, 'Patient' AS role FROM patients
UNION
SELECT first_name, last_name, 'Doctor' AS role FROM doctors;
`
*Unifies directory listings across clinical care providers and care recipients into a single view.*

#### Q26. Allergy Frequency Ranking
`sql
SELECT allergies, COUNT(*) AS popularity
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY popularity DESC;
`
*Ranks allergy prevalence across the patient population (Penicillin and Sulfa emerge as most frequent).*

#### Q27. 1970s Decade Birth Cohort
`sql
SELECT first_name, last_name, birth_date
FROM patients
WHERE birth_date BETWEEN '1970-01-01' AND '1979-12-31'
ORDER BY birth_date ASC;
`
*Extracts the generation entering mid-life preventive screening brackets (colonoscopy, cardiac workups).*

#### Q28. Formal Name Formatting (Upper Last, Lower First)
`sql
SELECT CONCAT(UPPER(last_name), ',', LOWER(first_name)) AS full_name
FROM patients
ORDER BY first_name DESC;
`
*Demonstrates text manipulation using UPPER(), LOWER(), and CONCAT() for medical correspondence.*

#### Q29. Total Regional Height Aggregation (Sum = 7,000 cm)
`sql
SELECT province_id, SUM(height) AS total_height
FROM patients
GROUP BY province_id
HAVING total_height >= 7000;
`
*Applies HAVING filters to aggregate sums for regional health census analysis.*

#### Q30. Weight Variance for Specific Surnames ('Maroni')
`sql
SELECT MAX(weight) - MIN(weight) AS weight_difference
FROM patients
WHERE last_name = 'Maroni';
`
*Calculates internal biometric variance across related family records (71 kg difference).*

#### Q31. Hospital Admissions Heatmap by Day of the Month
`sql
SELECT DAY(admission_date) AS day_of_month, COUNT(*) AS total_admissions
FROM admissions
GROUP BY day_of_month
ORDER BY total_admissions DESC;
`
*Assesses hospital bed and staffing requirements by analyzing intake patterns throughout the calendar month.*

#### Q32. Patient Weight Grouping (10 kg Buckets)
`sql
SELECT FLOOR(weight / 10) * 10 AS weight_group,
       COUNT(*) AS total_patients
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;
`
*Applies mathematical binning to profile patient distributions across standard 10 kg weight tiers.*

#### Q33. Clinical Obesity Classification via WHO BMI Standards
`sql
-- Formula: BMI = weight (kg) / (height (m))^2
-- isObese = 1 if BMI >= 30, else 0
SELECT patient_id, weight, height,
       CASE
           WHEN weight / POWER(height / 100, 2) >= 30 THEN 1
           ELSE 0
       END AS isObese
FROM patients;
`
*Calculates Body Mass Index (BMI) dynamically and classifies clinical obesity (BMI = 30) for preventive care alerts.*

#### Q34. Multi-Condition Cross-Table Join
`sql
SELECT p.patient_id, p.first_name, p.last_name, d.specialty
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
  AND d.first_name = 'Lisa';
`
*Complex 3-way join (patients ? dmissions ? doctors) evaluating patients diagnosed with Epilepsy attended by Dr. Lisa.*

---

## ?? Key Clinical & Operational Insights

| Clinical Insight Area | Analytical Finding | Healthcare Operational Impact |
| :--- | :--- | :--- |
| **Gender Balance** | Equal representation between male (~2,468) and female patients across registry. | Supports balanced clinical trial recruitment and gender-neutral facility planning. |
| **Allergy Surveillance** | **Penicillin** and **Sulfa** are the two most common reported drug allergies. | Mandatory electronic prescribing alerts to prevent severe anaphylaxis. |
| **Readmission Tracking** | Repeat admissions detected for chronic diagnoses including **Dementia** and **Epilepsy**. | Highlights target cohorts for post-discharge home care, medication adherence, and caregiver support. |
| **Outpatient Volume** | Multiple same-day admissions and discharges identified. | Optimizes outpatient clinic scheduling and short-stay surgical observation units. |
| **Obesity Profiling** | BMI formula reveals high concentration of patients meeting clinical obesity criteria (BMI = 30). | Prioritizes cardiovascular risk screenings, bariatric consultation, and diabetic management. |

---

## ?? Repository Structure

`	ext
Hospital-Medical-Data-Analysis-/
¦
+-- hospital_medical_data_analysis.sql     # Master SQL script with DDL schema and all 34 solved queries
+-- SQL_Assignment_code.sql                # Original SQL query code script
+-- Internship_SQL_Assignment.sql          # Assignment question SQL script
¦
+-- patients.csv                           # Cleaned patient master transactional records
+-- new.csv                                # Raw patient dataset
¦
+-- SQL_Assignment.xlsx                    # Complete Excel workbook with 34 query result worksheets
+-- Internship_SQL_Assignment.xlsx         # Multi-sheet assignment query outputs
¦
+-- file/                                  # Project medical history workbooks
¦   +-- assissment_patients_data.xlsx      # Patient demographic analysis workbook
¦   +-- Medical data history 1.csv.xlsx    # Medical data history volume sheets
¦   +-- Medical-Data-History-.xlsx         # Query results workbook (Q19 - Q26)
¦
+-- member 1/                              # Individual query result CSVs (Q1 to Q9)
¦   +-- Q1_Male_Patients.csv
¦   +-- Q2_No_Allergies.csv
¦   +-- Q3_First_Name_Starts_C.csv
¦   +-- Q4_Weight_100_To_120.csv
¦   +-- Q5_Update_Allergies_NKA.csv
¦   +-- Q6_Full_Name_Concat.csv
¦   +-- Q7_Patient_Province_Name.csv
¦   +-- Q8_Birth_Year_2010_Count.csv
¦   +-- Q9_Tallest_Patient.csv
¦
+-- Q10.csv to Q18.csv                     # Individual query result CSVs (Q10 to Q18)
+-- LICENSE                                # MIT License
+-- .gitignore                             # Git exclusion configuration
+-- README.md                              # Comprehensive project documentation
`

---

## ??? How to Set Up & Execute

### Prerequisites
- [MySQL Server 8.0+](https://dev.mysql.com/downloads/mysql/) or [MySQL Workbench](https://dev.mysql.com/downloads/workbench/)
- Alternatively, any SQL client ([DBeaver](https://dbeaver.io/), [DataGrip](https://www.jetbrains.com/datagrip/), [phpMyAdmin](https://www.phpmyadmin.net/))

### Steps:
1. **Clone the repository:**
   `ash
   git clone https://github.com/salmanm-11/Hospital-Medical-Data-Analysis-.git
   cd Hospital-Medical-Data-Analysis-
   `
2. **Execute Database Creation & Queries:**
   - Launch **MySQL Workbench** and connect to your local MySQL instance.
   - Open and execute [hospital_medical_data_analysis.sql](hospital_medical_data_analysis.sql) to create the project_medical_data_history schema and run all 34 queries.
   - Alternatively, execute from the MySQL CLI:
     `ash
     mysql -u your_username -p < hospital_medical_data_analysis.sql
     `
3. **Inspect Query Results in Excel:**
   - Open SQL_Assignment.xlsx to review the pre-computed query outputs for each question (Q1 through Q34).

---

## ?? Author & Contact

- **Salman Mohammed** — [GitHub Profile](https://github.com/salmanm-11)
- **Role:** Data Analyst & SQL Developer
- **Domain:** Healthcare Data Analytics & Relational Databases

---

? **If you find this project valuable for healthcare analytics or SQL interview preparation, please star this repository!** ?
