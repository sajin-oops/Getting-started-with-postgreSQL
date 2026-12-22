 -- Recursive CTE

/*

what is a Recursive CTE?
A Recursive CTE is a SQL query that calls itself repeatedly until a stopping condition is reached.

Think of it like a loop in Python.
- Normal CTE → Executes a query and returns results.
- Recursive CTE → Repeats a query using its previous result.

*/


-- Example query
WITH RECURSIVE numbers AS(
	SELECT 1 AS num

	UNION ALL

	SELECT num + 1
	FROM numbers
	WHERE num < 5
)
SELECT * FROM numbers;


-- another example query
WITH RECURSIVE numbers AS(
	SELECT 2 AS num

	UNION ALL

	SELECT num + 1
	FROM numbers
	WHERE num < 10
)
SELECT * FROM numbers;


-- another example query
WITH RECURSIVE numbers AS(
	SELECT 2 AS num

	UNION ALL

	SELECT num + 2
	FROM numbers
	WHERE num < 10 
)
SELECT * FROM numbers;

/*

A Recursive CTE is a SQL query that repeatedly executes a query using its previous result until the stopping condition becomes false


*/

ALTER TABLE employees ADD COLUMN manager_id INT;

SELECT * FROM employees;

-- Correcting employee id
UPDATE employees
SET employee_id = 4 
where name = 'Sky';


-- Assigning managers
UPDATE employees 
SET manager_id = 1
WHERE name = 'Gun';

UPDATE employees 
SET manager_id = 2
WHERE name = 'Cloud';

UPDATE employees 
SET manager_id = 3
WHERE name = 'Sky';


WITH RECURSIVE employee_hierarchy AS (

	SELECT employee_id,name,manager_id,
	1 AS level 
	FROM employees WHERE manager_id IS NULL

	UNION ALL

	SELECT e.employee_id,e.name,e.manager_id,eh.level + 1
	FROM employees e
	JOIN employee_hierarchy eh
	ON e.manager_id = eh.employee_id 
)
SELECT * FROM employee_hierarchy;


	
SELECT employee_id,name,manager_id,
1 AS level 
FROM employees WHERE manager_id IS NULL


SELECT * FROM employees;


--Find all employees reporting to a particular manager

WITH RECURSIVE employee_hierarchy AS(

	SELECT employee_id,name,salary,manager_id,
	1 AS level
	FROM employees
	WHERE name = 'Gun'

	UNION ALL

	SELECT e.employee_id,e.name,e.salary,e.manager_id,eh.level + 1
	FROM employees e
	JOIN employee_hierarchy eh
	ON e.manager_id = eh.employee_id
)
SELECT * FROM employee_hierarchy;

-- Let's go deeper
-- A recursive CTE has two parts the anchor(runs once) and the recursive member(runs repeatedly)
-- The key point is that each round sees only the rows from the previous round, not everything collected so far

--Normal CTE
WITH employee_cte AS(
	SELECT * FROM employees WHERE salary > 80000
)
SELECT * FROM employee_cte


-- Calculate average salary
WITH avg_salary AS(
	SELECT AVG(salary) AS avg_salary FROM employees
)
SELECT * FROM avg_salary;


-- Find employees earning above average salary
WITH avg_salary AS(
	SELECT AVG(salary) AS average 								
	FROM employees
)
SELECT * FROM employees
WHERE salary >(SELECT average FROM avg_salary);


-- Count employees under each manager
WITH manager_count AS(
	SELECT manager_id,COUNT(*) AS total_employees
	FROM employees
	WHERE manager_id IS NOT NULL 
	GROUP BY manager_id 
)
SELECT * FROM manager_count;


SELECT * FROM employees;

-- Find the highest-paid employee
WITH highest_paid AS(
	SELECT * FROM employees
	ORDER BY salary DESC LIMIT 1
)
SELECT * FROM highest_paid;



-- Find employees whose salary is greater than 60,000 using a CTE.
WITH above_60000 AS(
	SELECT * FROM employees 
	WHERE salary >= 60000
)
SELECT * FROM above_60000;
 

-- Find employees whose salary is below the average salary.
WITH avg_salary AS(
	SELECT AVG(salary) AS average_salary FROM employees
)
SELECT * FROM employees WHERE salary < (SELECT average_salary FROM avg_salary);
  
SELECT * FROM employees;
