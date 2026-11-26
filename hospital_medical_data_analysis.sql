/* ==============================================================================
   PROJECT: Hospital Medical Data Analysis & Patient Health Analytics
   AUTHOR: Salman Mohammed
   DATABASE: project_medical_data_history
   DIALECT: MySQL 8.0+
   DESCRIPTION:
     Comprehensive relational database analysis of hospital patient records,
     clinical admissions, medical diagnoses, demographic trends, and physician
     allocations across 34 clinical and operational business queries.
   ============================================================================== */

-- ==============================================================================
-- 1. DATABASE SETUP & SCHEMA DEFINITION (DDL)
-- ==============================================================================

CREATE DATABASE IF NOT EXISTS project_medical_data_history;
USE project_medical_data_history;

-- Table 1: Provinces / Geographic Regions
CREATE TABLE IF NOT EXISTS province_names (
    province_id CHAR(2) PRIMARY KEY,
    province_name VARCHAR(50) NOT NULL
);

-- Table 2: Patients Master Table
CREATE TABLE IF NOT EXISTS patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    birth_date DATE NOT NULL,
    city VARCHAR(50) NOT NULL,
    province_id CHAR(2) NOT NULL,
    allergies VARCHAR(100) DEFAULT NULL,
    height DECIMAL(5, 2) NOT NULL, -- in cm
    weight DECIMAL(5, 2) NOT NULL, -- in kg
    FOREIGN KEY (province_id) REFERENCES province_names(province_id)
);

-- Table 3: Doctors / Attending Physicians
CREATE TABLE IF NOT EXISTS doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialty VARCHAR(50) NOT NULL
);

-- Table 4: Hospital Admissions
CREATE TABLE IF NOT EXISTS admissions (
    patient_id INT NOT NULL,
    admission_date DATE NOT NULL,
    discharge_date DATE NOT NULL,
    diagnosis VARCHAR(100) NOT NULL,
    attending_doctor_id INT NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (attending_doctor_id) REFERENCES doctors(doctor_id)
);


-- ==============================================================================
-- 2. PART 1: FOUNDATIONAL FILTERING & BASIC DEMOGRAPHICS (Q1 - Q10)
-- ==============================================================================

-- Q1. Show first name, last name, and gender of patients whose gender is 'M'
SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';

-- Q2. Show first name and last name of patients who do not have allergies (NULL)
SELECT first_name, last_name
FROM patients
WHERE allergies IS NULL;

-- Q3. Show first name of patients that starts with the letter 'C'
SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';

-- Q4. Show first name and last name of patients that weigh within the range of 100 to 120 (inclusive)
SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;

-- Q5. Update the patients table for allergies column: update NULL values to 'NKA' (No Known Allergies)
UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL;

-- Q6. Show first name and last name concatenated into one column named 'full_name'
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;

-- Q7. Show first name, last name, and the patient's full province name using a table JOIN
SELECT p.first_name, p.last_name, pr.province_name
FROM patients p
JOIN province_names pr
ON p.province_id = pr.province_id;

-- Q8. Show how many patients have a birth_date with 2010 as the birth year
SELECT COUNT(*) AS total_patients
FROM patients
WHERE YEAR(birth_date) = 2010;

-- Q9. Show the first name, last name, and height of the patient with the greatest height
SELECT first_name, last_name, height
FROM patients
ORDER BY height DESC
LIMIT 1;

-- Q10. Show all columns for patients who have one of the following patient_ids: 1, 45, 534, 879, 1000
SELECT *
FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);


-- ==============================================================================
-- 3. PART 2: ADMISSIONS, DEMOGRAPHICS & AGGREGATE METRICS (Q11 - Q18)
-- ==============================================================================

-- Q11. Show the total number of admissions recorded in the hospital database
SELECT COUNT(*) AS total_admissions
FROM admissions;

-- Q12. Show all columns from admissions where the patient was admitted and discharged on the same day
SELECT *
FROM admissions
WHERE admission_date = discharge_date;

-- Q13. Show the total number of admissions for patient_id 579
SELECT COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579;

-- Q14. Based on the cities that patients live in, show unique cities in province_id 'NS' (Nova Scotia)
SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';

-- Q15. Write a query to find the first_name, last_name, and birth_date of patients who have height > 160 and weight > 70
SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160 AND weight > 70;

-- Q16. Show unique birth years from patients and order them ascending
SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;

-- Q17. Show unique first names from the patients table which occur only once in the entire list
SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(first_name) = 1;

-- Q18. Show patient_id and first_name where first_name starts and ends with 's' and is at least 6 characters long
SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 's%s'
AND LENGTH(first_name) >= 6;


-- ==============================================================================
-- 4. PART 3: ADVANCED JOINS, GROUP BY, CASE LOGIC & CLINICAL METRICS (Q19 - Q34)
-- ==============================================================================

-- Q19. Show patient_id, first_name, last_name from patients whose admission diagnosis is 'Dementia'
SELECT p.patient_id, p.first_name, p.last_name
FROM patients p
JOIN admissions a
ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';

-- Q20. Display each patient's first_name, ordered by the length of the name first, and then alphabetically
SELECT first_name
FROM patients
ORDER BY LENGTH(first_name), first_name;

-- Q21 & Q22. Show the total count of male patients and female patients in the patients table in a single row
SELECT
    SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_count,
    SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_count
FROM patients;

-- Q23. Show patient_id and diagnosis from admissions where patients were admitted for the same diagnosis more than once
SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;

-- Q24. Show city and the total number of patients from each city. Order from most to least, then city ascending
SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC, city ASC;

-- Q25. Show first name, last name, and role for every individual in the hospital (Patients and Doctors)
SELECT first_name, last_name, 'Patient' AS role FROM patients
UNION
SELECT first_name, last_name, 'Doctor' AS role FROM doctors;

-- Q26. Show all allergies ordered by popularity/frequency, excluding NULL values
SELECT allergies, COUNT(*) AS popularity
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY popularity DESC;

-- Q27. Show all patients born in the 1970s decade (1970-01-01 to 1979-12-31), ordered by birth_date ascending
SELECT first_name, last_name, birth_date
FROM patients
WHERE birth_date BETWEEN '1970-01-01' AND '1979-12-31'
ORDER BY birth_date ASC;

-- Q28. Format patient's full name: LAST_NAME in uppercase, comma, and first_name in lowercase; ordered by first_name descending
SELECT CONCAT(UPPER(last_name), ',', LOWER(first_name)) AS full_name
FROM patients
ORDER BY first_name DESC;

-- Q29. Show province_id and the sum of heights for provinces where total patient height is >= 7,000 cm
SELECT province_id, SUM(height) AS total_height
FROM patients
GROUP BY province_id
HAVING total_height >= 7000;

-- Q30. Show the weight difference between the largest weight and smallest weight for patients with the last name 'Maroni'
SELECT MAX(weight) - MIN(weight) AS weight_difference
FROM patients
WHERE last_name = 'Maroni';

-- Q31. Show the day of the month (1-31) and total admissions that occurred on that calendar day, sorted descending
SELECT DAY(admission_date) AS day_of_month, COUNT(*) AS total_admissions
FROM admissions
GROUP BY day_of_month
ORDER BY total_admissions DESC;

-- Q32. Group patients into 10 kg weight buckets (e.g. 60-69, 70-79) and count patients in each bucket
SELECT FLOOR(weight / 10) * 10 AS weight_group,
       COUNT(*) AS total_patients
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;

-- Q33. Calculate patient BMI and classify Obesity status (isObese = 1 if BMI >= 30, else 0)
-- Formula: BMI = weight (kg) / (height (m))^2
SELECT patient_id, weight, height,
       CASE
           WHEN weight / POWER(height / 100, 2) >= 30 THEN 1
           ELSE 0
       END AS isObese
FROM patients;

-- Q34. Show patient_id, first_name, last_name, and attending doctor specialty for patients diagnosed with 'Epilepsy'
-- treated by an attending physician whose first name is 'Lisa'
SELECT p.patient_id, p.first_name, p.last_name, d.specialty
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
  AND d.first_name = 'Lisa';
