-- Question 1
-- Find employees (EmployeeId, LastName, MiddleName, FirstName)
-- working in department 'NC'.

SELECT
    EmployeeId,
    LastName,
    MiddleName,
    FirstName
FROM EMPLOYEES
WHERE DepartmentId = 'NC';
GO


-- Question 2
-- Find employees (EmployeeId, LastName, MiddleName, FirstName, Gender)
-- with a salary greater than 2,000,000.

SELECT
    EmployeeId,
    LastName,
    MiddleName,
    FirstName,
    Gender
FROM EMPLOYEES
WHERE Salary > 2000000;
GO


-- Question 3
-- Find employee full names and the department names they
-- belong to with a salary from 2,000,000 to 3,000,000.

SELECT
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName,
    d.DepartmentName
FROM EMPLOYEES e
INNER JOIN DEPARTMENTS d
    ON d.DepartmentId = e.DepartmentId
WHERE e.Salary BETWEEN 2000000 AND 3000000;
GO


-- Question 4
-- Find employees with a salary greater than 2,500,000 in department NC
-- or employees with a salary greater than 3,000,000 in department DH.

SELECT
    EmployeeId,
    CONCAT_WS(' ', LastName, MiddleName, FirstName) AS FullName
FROM EMPLOYEES
WHERE (Salary > 2500000 AND DepartmentId = 'NC')
    OR (Salary > 3000000 AND DepartmentId = 'DH');
GO


-- Question 5
-- List the full names of employees in 'Ho Chi Minh City'.

SELECT CONCAT_WS(' ', LastName, MiddleName, FirstName) AS FullName
FROM EMPLOYEES
WHERE Address LIKE N'%Ho Chi Minh City%';
GO


-- Question 6
-- List the full names of employees
-- whose last name starts with the character 'N'.

SELECT CONCAT_WS(' ', LastName, MiddleName, FirstName) AS FullName
FROM EMPLOYEES
WHERE LastName LIKE N'N%';
GO


-- Question 7
-- List the birth date and address of employee 'Dinh Ba Tien'.

SELECT
    BirthDate,
    Address
FROM EMPLOYEES
WHERE CONCAT_WS(' ', LastName, MiddleName, FirstName) = N'Dinh Ba Tien';
GO


-- Question 8
-- List employees whose birth year
-- is between 1960 and 1965.

SELECT CONCAT_WS(' ', LastName, MiddleName, FirstName) AS FullName
FROM EMPLOYEES
WHERE YEAR(BirthDate) BETWEEN 1960 AND 1965;
GO


-- Question 9
-- List employees and their ages.

SELECT
    CONCAT_WS(' ', LastName, MiddleName, FirstName) AS FullName,
    DATEDIFF(YEAR, BirthDate, GETDATE()) AS Age
FROM EMPLOYEES;
GO


-- Question 10
-- List dependents under 18 years old
-- of employees with ID '001'.

SELECT
    CONCAT_WS(' ', LastName, FirstName) AS DependentName,
    EmployeeId
FROM DEPENDENTS
WHERE DATEDIFF(YEAR, BirthDate, GETDATE()) < 18
    AND EmployeeId = '001';
GO


-- Question 11
-- List all female employees over 30 years old.

SELECT CONCAT_WS(' ', LastName, MiddleName, FirstName) AS FullName
FROM EMPLOYEES
WHERE Gender = N'Female'
    AND DATEDIFF(YEAR, BirthDate, GETDATE()) > 30;
GO


-- Question 12
-- For each department, list the department name
-- and department locations.

SELECT
    d.DepartmentName,
    dl.Location
FROM DEPARTMENTS d
INNER JOIN DEPARTMENT_LOCATIONS dl
    ON dl.DepartmentId = d.DepartmentId;
GO


-- Question 13
-- Find the names of department managers for each department.

SELECT DISTINCT
    d.DepartmentName,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS ManagerName
FROM DEPARTMENTS d
INNER JOIN EMPLOYEES e
    ON e.EmployeeId = d.ManagerId;
GO


-- Question 14
-- Find ProjectName, ProjectId, Location, DepartmentName, DepartmentId, ManagerId, ManagerStartDate.

SELECT
    p.ProjectName,
    p.ProjectId,
    p.Location,
    d.DepartmentName,
    d.DepartmentId,
    d.ManagerId,
    d.ManagerStartDate
FROM PROJECTS p
INNER JOIN DEPARTMENTS d
    ON d.DepartmentId = p.DepartmentId;
GO


-- Question 15
-- Find the names and addresses of all employees
-- in the 'Research' department.

SELECT
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName,
    e.Address
FROM EMPLOYEES e
INNER JOIN DEPARTMENTS d
    ON d.DepartmentId = e.DepartmentId
WHERE d.DepartmentName = N'Research';
GO


-- Question 16
-- Find the names of female employees and their dependents' names.

SELECT
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName,
    CONCAT_WS(' ', dep.LastName, dep.FirstName) AS DependentName
FROM EMPLOYEES e
INNER JOIN DEPENDENTS dep
    ON dep.EmployeeId = e.EmployeeId
WHERE e.Gender = N'Female';
GO


-- Question 17
-- Find the IDs and names of employees in the 'Research' department
-- participating in project 'Computerization' working
-- 20 hours/week.

SELECT
    e.EmployeeId,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName
FROM EMPLOYEES e
INNER JOIN DEPARTMENTS d
    ON d.DepartmentId = e.DepartmentId
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
INNER JOIN PROJECTS p
    ON p.ProjectId = a.ProjectId
WHERE d.DepartmentName = N'Research'
    AND p.ProjectName = N'Computerization'
    AND a.HoursWorked = 20;
GO


-- Question 18
-- For every project in 'Hanoi', list project IDs (ProjectId),
-- and the name of the department controlling the project.

SELECT
    p.ProjectId,
    d.DepartmentName
FROM PROJECTS p
INNER JOIN DEPARTMENTS d
    ON d.DepartmentId = p.DepartmentId
WHERE p.Location = N'Hanoi';
GO


-- Question 19
-- For each project in 'Hanoi', list the project name,
-- department name, full name and start date as manager of the manager
-- of the department controlling that project.

SELECT
    p.ProjectName,
    d.DepartmentName,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS ManagerName,
    d.ManagerStartDate
FROM PROJECTS p
INNER JOIN DEPARTMENTS d
    ON d.DepartmentId = p.DepartmentId
INNER JOIN EMPLOYEES e
    ON e.EmployeeId = d.ManagerId
WHERE p.Location = N'Hanoi';
GO


-- Question 20
-- For each project in 'Hanoi', list the department name (DepartmentName),
-- manager full name (LastName, MiddleName, FirstName)
-- as well as address (Address) and birth date (BirthDate) of that manager.

SELECT
    d.DepartmentName,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS ManagerName,
    e.Address,
    e.BirthDate
FROM DEPARTMENTS d
INNER JOIN PROJECTS p
    ON p.DepartmentId = d.DepartmentId
INNER JOIN EMPLOYEES e
    ON e.EmployeeId = d.ManagerId
WHERE p.Location = N'Hanoi';
GO


-- Question 21
-- For each employee, list the employee's full name
-- and their direct supervisor's full name.

SELECT
    CONCAT_WS(' ', e1.LastName, e1.MiddleName, e1.FirstName) AS EmployeeName,
    CONCAT_WS(' ', e2.LastName, e2.MiddleName, e2.FirstName) AS SupervisorName
FROM EMPLOYEES e1
LEFT JOIN EMPLOYEES e2
    ON e2.EmployeeId = e1.SupervisorId;
GO


-- Question 22
-- For each employee, list the employee's full name and the full name
-- of the manager of the department the employee works in.

SELECT
    CONCAT_WS(' ', e1.LastName, e1.MiddleName, e1.FirstName) AS EmployeeName,
    CONCAT_WS(' ', e2.LastName, e2.MiddleName, e2.FirstName) AS ManagerName
FROM EMPLOYEES e1
LEFT JOIN DEPARTMENTS d
    ON d.DepartmentId = e1.DepartmentId
LEFT JOIN EMPLOYEES e2
    ON e2.EmployeeId = d.ManagerId;
GO


-- Question 23
-- List employee full names (LastName, MiddleName, FirstName)
-- and the names of projects they participate in, if any.

SELECT
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName,
    p.ProjectName
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
INNER JOIN PROJECTS p
    ON p.ProjectId = a.ProjectId;
GO


-- Question 24
-- List the names of projects that employee 'Dinh Ba Tien'
-- has participated in.

SELECT
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName,
    p.ProjectName
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
INNER JOIN PROJECTS p
    ON p.ProjectId = a.ProjectId
WHERE CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) = N'Dinh Ba Tien';
GO


-- Question 25
-- List the number of projects in the company.

SELECT COUNT(ProjectId) AS TotalProjects
FROM PROJECTS;
GO


-- Question 26
-- List the number of projects controlled by the 'Research' department.

SELECT COUNT(p.ProjectId) AS TotalProjects
FROM PROJECTS p
INNER JOIN DEPARTMENTS d
    ON d.DepartmentId = p.DepartmentId
WHERE d.DepartmentName = N'Research';
GO


-- Question 27
-- List the average salary of all female employees.

SELECT AVG(Salary) AS AverageSalary
FROM EMPLOYEES
WHERE Gender = N'Female';
GO


-- Question 28
-- List the number of dependents of employee 'Dinh Ba Tien'.

SELECT COUNT(dep.FirstName) AS DependentCount
FROM DEPENDENTS dep
INNER JOIN EMPLOYEES e
    ON e.EmployeeId = dep.EmployeeId
WHERE CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) = N'Dinh Ba Tien';
GO


-- Question 29
-- For each project, list the project name (ProjectName)
-- and the total weekly working hours
-- of all employees participating in that project.

SELECT
    p.ProjectName,
    SUM(a.HoursWorked) AS TotalHoursWorked
FROM PROJECTS p
INNER JOIN ASSIGNMENTS a
    ON a.ProjectId = p.ProjectId
GROUP BY
    p.ProjectId,
    p.ProjectName;
GO


-- Question 30
-- For each project, list how many employees participate
-- in that project.

SELECT
    p.ProjectId,
    p.ProjectName,
    COUNT(DISTINCT a.EmployeeId) AS EmployeeCount
FROM PROJECTS p
INNER JOIN ASSIGNMENTS a
    ON a.ProjectId = p.ProjectId
GROUP BY
    p.ProjectId,
    p.ProjectName;
GO


-- Question 31
-- For each project, list the project name and the number of tasks
-- in this project.

SELECT
    p.ProjectName,
    COUNT(DISTINCT a.EmployeeId) AS TaskCount
FROM PROJECTS p
INNER JOIN ASSIGNMENTS a
    ON a.ProjectId = p.ProjectId
GROUP BY
    p.ProjectId,
    p.ProjectName;
GO


-- Question 32
-- For each task in the project named 'Training',
-- list the number of assigned employees.

SELECT
    p.ProjectId,
    p.ProjectName,
    COUNT(DISTINCT a.EmployeeId) AS AssignedEmployeeCount
FROM PROJECTS p
INNER JOIN ASSIGNMENTS a
    ON a.ProjectId = p.ProjectId
WHERE p.ProjectName = N'Training'
GROUP BY
    p.ProjectId,
    p.ProjectName;
GO


-- Question 33
-- For each employee, list the employee's full name
-- and how many dependents that employee has.

SELECT
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName,
    COUNT(DISTINCT dep.FirstName) AS DependentCount
FROM EMPLOYEES e
LEFT JOIN DEPENDENTS dep
    ON dep.EmployeeId = e.EmployeeId
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName;
GO


-- Question 34
-- For each employee, list the number of employees
-- they directly supervise.

SELECT
    sup.EmployeeId,
    CONCAT_WS(' ', sup.LastName, sup.MiddleName, sup.FirstName) AS SupervisorName,
    COUNT(sub.EmployeeId) AS SupervisedCount
FROM EMPLOYEES sup
LEFT JOIN EMPLOYEES sub
    ON sub.SupervisorId = sup.EmployeeId
GROUP BY
    sup.EmployeeId,
    sup.LastName,
    sup.MiddleName,
    sup.FirstName;
GO


-- Question 35
-- For each department, list the department name (DepartmentName)
-- and the average salary of employees working
-- for that department.

SELECT
    d.DepartmentName,
    AVG(e.Salary) AS AverageSalary
FROM DEPARTMENTS d
INNER JOIN EMPLOYEES e
    ON e.DepartmentId = d.DepartmentId
GROUP BY
    d.DepartmentId,
    d.DepartmentName;
GO


-- Question 36
-- For departments with an average salary greater than 30,000,
-- list the department name and the number of employees
-- in that department.

SELECT
    d.DepartmentName,
    COUNT(e.EmployeeId) AS EmployeeCount
FROM DEPARTMENTS d
INNER JOIN EMPLOYEES e
    ON e.DepartmentId = d.DepartmentId
GROUP BY
    d.DepartmentId,
    d.DepartmentName
HAVING AVG(e.Salary) > 30000;
GO


-- Question 37
-- For each department, list the department name
-- and the number of projects that department controls.

SELECT
    d.DepartmentName,
    COUNT(p.ProjectId) AS ProjectCount
FROM DEPARTMENTS d
LEFT JOIN PROJECTS p
    ON p.DepartmentId = d.DepartmentId
GROUP BY
    d.DepartmentId,
    d.DepartmentName;
GO


-- Question 38
-- For each department, list the department name,
-- manager's full name
-- and the number of projects that department controls.

SELECT
    d.DepartmentName,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS ManagerName,
    COUNT(p.ProjectId) AS ProjectCount
FROM DEPARTMENTS d
LEFT JOIN EMPLOYEES e
    ON e.EmployeeId = d.ManagerId
LEFT JOIN PROJECTS p
    ON p.DepartmentId = d.DepartmentId
GROUP BY
    d.DepartmentId,
    d.DepartmentName,
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName;
GO


-- Question 39
-- List the number of projects taking place at each location.

SELECT
    Location,
    COUNT(ProjectId) AS ProjectCount
FROM PROJECTS
GROUP BY Location;
GO


-- Question 40
-- List projects (ProjectId) that have: an employee with last name
-- (LastName) 'Dinh' or a department manager controlling the project
-- with last name (LastName) 'Dinh'.

SELECT DISTINCT p.ProjectId
FROM PROJECTS p
LEFT JOIN ASSIGNMENTS a
    ON a.ProjectId = p.ProjectId
INNER JOIN EMPLOYEES e_assigned
    ON e_assigned.EmployeeId = a.EmployeeId
LEFT JOIN DEPARTMENTS d
    ON d.DepartmentId = p.DepartmentId
LEFT JOIN EMPLOYEES e_mgr
    ON e_mgr.EmployeeId = d.ManagerId
WHERE e_assigned.LastName = N'Dinh'
    OR e_mgr.LastName = N'Dinh';
GO


-- Question 41
-- List employees (LastName, MiddleName, FirstName)
-- with more than 2 dependents.

SELECT
    e.LastName,
    e.MiddleName,
    e.FirstName
FROM EMPLOYEES e
INNER JOIN DEPENDENTS dep
    ON dep.EmployeeId = e.EmployeeId
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName
HAVING COUNT(dep.FirstName) > 2;
GO


-- Question 42
-- List employees (LastName, MiddleName, FirstName)
-- who have no dependents.

SELECT
    e.LastName,
    e.MiddleName,
    e.FirstName
FROM EMPLOYEES e
LEFT JOIN DEPENDENTS dep
    ON dep.EmployeeId = e.EmployeeId
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName
HAVING COUNT(dep.FirstName) = 0;
GO


-- Question 43
-- List department managers (LastName, MiddleName, FirstName)
-- who have at least one dependent.

SELECT
    e.LastName,
    e.MiddleName,
    e.FirstName
FROM EMPLOYEES e
INNER JOIN DEPARTMENTS d
    ON d.ManagerId = e.EmployeeId
INNER JOIN DEPENDENTS dep
    ON dep.EmployeeId = e.EmployeeId
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName
HAVING COUNT(dep.FirstName) >= 1;
GO


-- Question 44
-- Find the last name (LastName) of department managers who have no family/dependents.

SELECT DISTINCT e.LastName
FROM EMPLOYEES e
INNER JOIN DEPARTMENTS d
    ON d.ManagerId = e.EmployeeId
WHERE NOT EXISTS
(
    SELECT 1
    FROM DEPENDENTS dep
    WHERE dep.EmployeeId = e.EmployeeId
);
GO


-- Question 45
-- List employee full names (LastName, MiddleName, FirstName)
-- with a salary higher than the average salary
-- of the 'Research' department.

SELECT CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName
FROM EMPLOYEES e
WHERE e.Salary >
(
    SELECT AVG(e2.Salary)
    FROM EMPLOYEES e2
    INNER JOIN DEPARTMENTS d
        ON d.DepartmentId = e2.DepartmentId
    WHERE d.DepartmentName = N'Research'
);
GO


-- Question 46
-- List the department name and manager full name
-- of the department with the most employees.

SELECT TOP 1
    d.DepartmentName,
    CONCAT_WS(' ', e_mgr.LastName, e_mgr.MiddleName, e_mgr.FirstName) AS ManagerName
FROM DEPARTMENTS d
INNER JOIN EMPLOYEES e
    ON e.DepartmentId = d.DepartmentId
INNER JOIN EMPLOYEES e_mgr
    ON e_mgr.EmployeeId = d.ManagerId
GROUP BY
    d.DepartmentId,
    d.DepartmentName,
    e_mgr.LastName,
    e_mgr.MiddleName,
    e_mgr.FirstName
ORDER BY COUNT(e.EmployeeId) DESC;
GO


-- Question 47
-- Find full names (LastName, MiddleName, FirstName) and addresses (Address)
-- of employees working on a project in 'Ho Chi Minh City'
-- whose own department is not located in
-- 'Ho Chi Minh City'.

SELECT DISTINCT
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName,
    e.Address
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
INNER JOIN PROJECTS p
    ON p.ProjectId = a.ProjectId
WHERE p.Location LIKE N'%Ho Chi Minh City%'
    AND NOT EXISTS
    (
        SELECT 1
        FROM DEPARTMENT_LOCATIONS dl
        WHERE dl.DepartmentId = e.DepartmentId
            AND dl.Location LIKE N'%Ho Chi Minh City%'
    );
GO


-- Question 48
-- Generalizing question 47, find full names and addresses of employees
-- working on a project in a city whose own department
-- is not located in that city.

SELECT DISTINCT
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName,
    e.Address
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
INNER JOIN PROJECTS p
    ON p.ProjectId = a.ProjectId
WHERE p.Location IS NOT NULL
    AND NOT EXISTS
    (
        SELECT 1
        FROM DEPARTMENT_LOCATIONS dl
        WHERE dl.DepartmentId = e.DepartmentId
            AND dl.Location = p.Location
    );
GO


-- Question 49
-- List employees (LastName, MiddleName, FirstName)
-- working on every project of the company.

SELECT
    e.EmployeeId,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
WHERE (SELECT COUNT(*) FROM PROJECTS) > 0
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName
HAVING COUNT(DISTINCT a.ProjectId) =
(
    SELECT COUNT(*)
    FROM PROJECTS
);
GO


-- Question 50
-- List employees (LastName, MiddleName, FirstName)
-- assigned to all projects controlled by department
-- 'Research'.

SELECT
    e.EmployeeId,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
INNER JOIN PROJECTS p
    ON p.ProjectId = a.ProjectId
INNER JOIN DEPARTMENTS d
    ON d.DepartmentId = p.DepartmentId
WHERE d.DepartmentName = N'Research'
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName
HAVING COUNT(DISTINCT a.ProjectId) =
(
    SELECT COUNT(*)
    FROM PROJECTS p2
    INNER JOIN DEPARTMENTS d2
        ON d2.DepartmentId = p2.DepartmentId
    WHERE d2.DepartmentName = N'Research'
);
GO


-- Question 51
-- Find full names of employees participating in all projects
-- controlled by the department the employee belongs to.

SELECT
    e.EmployeeId,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
INNER JOIN PROJECTS p
    ON p.ProjectId = a.ProjectId
WHERE p.DepartmentId = e.DepartmentId
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName,
    e.DepartmentId
HAVING COUNT(DISTINCT a.ProjectId) =
(
    SELECT COUNT(*)
    FROM PROJECTS p2
    WHERE p2.DepartmentId = e.DepartmentId
);
GO


-- Question 52
-- Find employees (LastName, MiddleName, FirstName)
-- assigned to all projects that employee 'Dinh Ba Tien'
-- works on.

SELECT
    e.EmployeeId,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
WHERE a.ProjectId IN
(
    SELECT a2.ProjectId
    FROM ASSIGNMENTS a2
    INNER JOIN EMPLOYEES e2
        ON e2.EmployeeId = a2.EmployeeId
    WHERE CONCAT_WS(' ', e2.LastName, e2.MiddleName, e2.FirstName) = N'Dinh Ba Tien'
)
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName
HAVING COUNT(DISTINCT a.ProjectId) =
(
    SELECT COUNT(DISTINCT a3.ProjectId)
    FROM ASSIGNMENTS a3
    INNER JOIN EMPLOYEES e3
        ON e3.EmployeeId = a3.EmployeeId
    WHERE CONCAT_WS(' ', e3.LastName, e3.MiddleName, e3.FirstName) = N'Dinh Ba Tien'
);
GO


-- Question 53
-- List employees assigned to all
-- tasks in project 'Product X'.

SELECT
    e.EmployeeId,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
INNER JOIN PROJECTS p
    ON p.ProjectId = a.ProjectId
WHERE p.ProjectName = N'Product X'
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName
HAVING COUNT(*) =
(
    SELECT COUNT(*)
    FROM ASSIGNMENTS a2
    INNER JOIN PROJECTS p2
        ON p2.ProjectId = a2.ProjectId
    WHERE p2.ProjectName = N'Product X'
);
GO


-- Question 54
-- List employees participating in
-- all projects in Ho Chi Minh City.

SELECT
    e.EmployeeId,
    CONCAT_WS(' ', e.LastName, e.MiddleName, e.FirstName) AS FullName
FROM EMPLOYEES e
INNER JOIN ASSIGNMENTS a
    ON a.EmployeeId = e.EmployeeId
INNER JOIN PROJECTS p
    ON p.ProjectId = a.ProjectId
WHERE p.Location LIKE N'%Ho Chi Minh City%'
GROUP BY
    e.EmployeeId,
    e.LastName,
    e.MiddleName,
    e.FirstName
HAVING COUNT(DISTINCT a.ProjectId) =
(
    SELECT COUNT(*)
    FROM PROJECTS p2
    WHERE p2.Location LIKE N'%Ho Chi Minh City%'
);
GO


-- Question 55
-- List departments controlling all projects in Ho Chi Minh City.

SELECT
    d.DepartmentId,
    d.DepartmentName
FROM DEPARTMENTS d
INNER JOIN PROJECTS p
    ON p.DepartmentId = d.DepartmentId
WHERE p.Location LIKE N'%Ho Chi Minh City%'
GROUP BY
    d.DepartmentId,
    d.DepartmentName
HAVING COUNT(DISTINCT p.ProjectId) =
(
    SELECT COUNT(*)
    FROM PROJECTS p2
    WHERE p2.Location LIKE N'%Ho Chi Minh City%'
);
GO