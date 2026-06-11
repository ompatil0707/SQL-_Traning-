
CREATE TABLE EMPLOYEE (
    emp_id INT,
    name VARCHAR(50),
    department VARCHAR(50)
);


CREATE TABLE SALARY (
    emp_id INT,
    total_salary INT,
    financial_year VARCHAR(10)
);


CREATE TABLE PERFORMANCE (
    emp_id INT,
    greeting VARCHAR(100),
    tags VARCHAR(10) 
);


INSERT INTO EMPLOYEE (emp_id, name, department) VALUES
(1, 'Alice Smith', 'HR'),
(2, 'Bob Jones', 'IT'),
(3, 'Charlie Brown', 'Finance'),
(4, 'Diana Prince', 'IT'),
(5, 'Evan Wright', 'Marketing'),
(6, 'Fiona Gallagher', 'Finance'),
(7, 'George Clark', 'HR'),
(8, 'Hannah Abbott', 'Marketing'),
(9, 'Ian Malcolm', 'IT'),
(10, 'Julia Roberts', 'Sales');


INSERT INTO SALARY (emp_id, total_salary, financial_year) VALUES
(1, 60000, '2025-2026'),
(2, 85000, '2025-2026'),
(3, 75000, '2025-2026'),
(4, 90000, '2025-2026'),
(5, 65000, '2025-2026'),
(6, 72000, '2025-2026'),
(7, 58000, '2025-2026'),
(8, 67000, '2025-2026'),
(9, 95000, '2025-2026'),
(10, 80000, '2025-2026');


INSERT INTO PERFORMANCE (emp_id, greeting, tags) VALUES
(1, 'Welcome back Alice!', 'good'),
(2, 'Great job this year Bob!', 'best'),
(3, 'Needs improvement Charlie.', 'bad'),
(4, 'Excellent technical skills Diana.', 'best'),
(5, 'Solid marketing campaign Evan.', 'good'),
(6, 'Accurate financial reports Fiona.', 'good'),
(7, 'Attendance could be better George.', 'bad'),
(8, 'Creative ideas Hannah!', 'good'),
(9, 'Outstanding system architecture Ian.', 'best'),
(10, 'Met all sales targets Julia.', 'good');




SELECT EMPLOYEE.name, EMPLOYEE.department, PERFORMANCE.tags
FROM EMPLOYEE
JOIN PERFORMANCE ON EMPLOYEE.emp_id = PERFORMANCE.emp_id
WHERE PERFORMANCE.tags IN ('good', 'best');


SELECT EMPLOYEE.name, EMPLOYEE.department, SALARY.total_salary
FROM EMPLOYEE
JOIN SALARY ON EMPLOYEE.emp_id = SALARY.emp_id
ORDER BY SALARY.total_salary DESC
LIMIT 5;

