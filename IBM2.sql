/*
1. Write a query to select all employee records.
2. Find all employees who work in the Sales department.
3. Retrieve the EmployeeID, JobRole, and MonthlyIncome for employees earning more than 10,000.
4. Count the total number of employees in each department.
5. Calculate the average MonthlyIncome for employees in the R&D department.
6. List the top 5 employees with the highest MonthlyIncome.
7. Find the number of employees whose Attrition status is "Yes".
8. Show the number of employees grouped by JobRole and Gender.
9. Write a query to update the Attrition status to "No" for employees with more than 10 years at the company.
10. Using a CASE statement, categorize employees as:
'Senior' if YearsAtCompany > 10
'Mid-level' if YearsAtCompany between 5 and 10
'Junior' if YearsAtCompany < 5
Show EmployeeID and this category.
*/

-- A1 Write a query to select all employee records.

SELECT * FROM ibm;

-- A2 Find all employees who work in the Sales department.

SELECT * FROM ibm 
WHERE department = 'Sales';

-- A3 Retrieve the EmployeeID, JobRole, and MonthlyIncome for employees earning more than 10,000.

SELECT employeeid, jobrole, monthlyincome FROM ibm 
 	WHERE monthlyincome >= '10000';

-- A4 Count the total number of employees in each department.

SELECT department, count(*) FROM ibm GROUP BY department;

-- A5 Calculate the average MonthlyIncome for employees in the R&D department.

SELECT department, round(AVG(monthlyincome)) AS AVG_Income
FROM ibm 
	WHERE department = 'R&D'
	GROUP BY department;

-- A6 List the top 5 employees with the highest MonthlyIncome.

SELECT employeeid, department, monthlyincome 
FROM ibm 
	ORDER BY monthlyincome 
	DESC LIMIT 5;

-- A7 Find the number of employees whose Attrition status is "Yes".

SELECT attrition AS Attrition, COUNT(*) Total
FROM ibm 
	WHERE attrition = 'Yes'
	GROUP BY attrition;

-- A8 Show the number of employees grouped by JobRole and Gender.

SELECT jobrole, gender, COUNT(*) Total
FROM ibm
	GROUP BY jobrole, gender ORDER  BY jobrole;

-- A9 Write a query to update the Attrition status to "No" for employees with more than 10 years at the company.

UPDATE ibm
SET attrition = 'No'
WHERE yearsatcompany > 10;

SELECT * FROM ibm;

/* A10 
Using a CASE statement, categorize employees as:
 'Senior' if YearsAtCompany > 10
Mid-level' if YearsAtCompany between 5 and 10
'Junior' if YearsAtCompany < 5
Show EmployeeID and this category. 

*/

SELECT employeeid, yearsatcompany,
  CASE
    WHEN yearsatcompany > 10 THEN 'Senior'
    WHEN yearsatcompany  BETWEEN 5 AND 10 THEN 'Mid-level'
    WHEN yearsatcompany  < 5 THEN 'Junior'
  END AS ExperienceLevel
FROM ibm;


-- employee in job or not

SELECT employeeid,
       CASE 
           WHEN attrition = 'Yes' THEN 'Left Company'
           ELSE 'Still Working'
       END AS EmploymentStatus
FROM ibm;



SHOW COLUMNS FROM ibm;


-- CTE to find top 3 job by income 

WITH RoleIncome AS (
SELECT jobrole, 
         AVG(monthlyincome) AS Avg_salary
FROM ibm
  GROUP BY jobrole
)
SELECT * 
FROM RoleIncome
	ORDER BY Avg_salary DESC
	LIMIT 3;


-- CTE to find role based job satisfaction


WITH AvgSatisfaction AS (
SELECT AVG(jobsatisfaction) AS avg_sat
FROM ibm
)
SELECT i.employeeid, i.jobrole, i.jobsatisfaction
FROM ibm i
	JOIN AvgSatisfaction a
  	ON i.jobsatisfaction > a.avg_sat;



-- CTE Dept Based Attrition Rate


WITH DeptAttrition AS (
SELECT department,
   COUNT(*) AS total,
   SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM ibm
  GROUP BY department
)
SELECT department,
       ROUND((attrition_count / total) * 100, 2) AS attrition_rate_percent
FROM DeptAttrition;



-- CTE Dept Based Employee Ranking



WITH RankedEmployees AS (
  SELECT *,
         RANK() OVER (PARTITION BY department ORDER BY yearsatcompany DESC) AS dept_rank
  FROM ibm
)
SELECT * 
FROM RankedEmployees
WHERE dept_rank <= 3;





