-- Q10 Show all columns for patients who have one of the following patient_ids: 1, 45, 534, 879, 1000
USE project_medical_data_history;
SELECT * FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);

-- Q11. Show the total number of admissions
SELECT COUNT(*) AS total_admissions
FROM admissions;

-- Q12. Show all the columns from admissions where the patient was admitted and discharged on the same day
SELECT * FROM admissions
WHERE admission_date = discharge_date;

-- Q13. Show the total number of admissions for patient_id 579
SELECT COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579;

-- Q14. Based on the cities that patients live in, show unique cities in province_id 'NS'
SELECT DISTINCT city FROM patients
WHERE province_id = 'NS';

-- Q15. Find first_name, last_name, birth_date of patients with height > 160 and weight > 70
SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160 AND weight > 70;

-- Q16. Show unique birth years from patients ordered ascending
SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;

-- Q17. Show unique first names that occur only once
SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(first_name) = 1;

-- Q18. Show patient_id and first_name where first_name starts and ends with 's' and is at least 6 characters long
SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 's%s'
AND LENGTH(first_name) >= 6;









