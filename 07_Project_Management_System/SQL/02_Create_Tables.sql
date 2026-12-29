-- ============================================================
-- PROJECT MANAGEMENT SYSTEM
-- CREATE TABLES (ENGLISH SCHEMA)
-- ============================================================

USE PROJECT_DB;
GO

CREATE TABLE DEPARTMENTS
(
    DepartmentId VARCHAR(5),
    DepartmentName NVARCHAR(100),
    ManagerId VARCHAR(5),
    ManagerStartDate DATE,

    CONSTRAINT PK_DEPARTMENTS PRIMARY KEY (DepartmentId)
);
GO


CREATE TABLE EMPLOYEES
(
    EmployeeId VARCHAR(5),
    LastName NVARCHAR(20),
    MiddleName NVARCHAR(20),
    FirstName NVARCHAR(30),
    BirthDate DATE,
    Address NVARCHAR(100),
    Gender NVARCHAR(10),
    Salary DECIMAL(10, 2),
    SupervisorId VARCHAR(5),
    DepartmentId VARCHAR(5),

    CONSTRAINT PK_EMPLOYEES PRIMARY KEY (EmployeeId),

    CONSTRAINT FK_EMPLOYEES_DEPARTMENT
        FOREIGN KEY (DepartmentId)
        REFERENCES DEPARTMENTS (DepartmentId),

    CONSTRAINT FK_EMPLOYEES_SUPERVISOR
        FOREIGN KEY (SupervisorId)
        REFERENCES EMPLOYEES (EmployeeId),

    CONSTRAINT CHK_EMPLOYEES_GENDER CHECK (Gender IN (N'Male', N'Female'))
);
GO


ALTER TABLE DEPARTMENTS
ADD CONSTRAINT FK_DEPARTMENTS_MANAGER
    FOREIGN KEY (ManagerId)
    REFERENCES EMPLOYEES (EmployeeId);
GO


CREATE TABLE DEPARTMENT_LOCATIONS
(
    DepartmentId VARCHAR(5),
    Location NVARCHAR(100),

    CONSTRAINT PK_DEPARTMENT_LOCATIONS PRIMARY KEY (DepartmentId, Location),

    CONSTRAINT FK_DEPARTMENT_LOCATIONS_DEPARTMENT
        FOREIGN KEY (DepartmentId)
        REFERENCES DEPARTMENTS (DepartmentId)
);
GO


CREATE TABLE PROJECTS
(
    ProjectId VARCHAR(5),
    ProjectName NVARCHAR(100),
    Location NVARCHAR(100),
    DepartmentId VARCHAR(5),
    StartDate DATE,
    EndDate DATE,

    CONSTRAINT PK_PROJECTS PRIMARY KEY (ProjectId),

    CONSTRAINT FK_PROJECTS_DEPARTMENT
        FOREIGN KEY (DepartmentId)
        REFERENCES DEPARTMENTS (DepartmentId),

    CONSTRAINT CHK_PROJECTS_DATES CHECK (EndDate >= StartDate)
);
GO


CREATE TABLE ASSIGNMENTS
(
    EmployeeId VARCHAR(5),
    ProjectId VARCHAR(5),
    HoursWorked INT,

    CONSTRAINT PK_ASSIGNMENTS PRIMARY KEY (EmployeeId, ProjectId),

    CONSTRAINT FK_ASSIGNMENTS_EMPLOYEE
        FOREIGN KEY (EmployeeId)
        REFERENCES EMPLOYEES (EmployeeId),

    CONSTRAINT FK_ASSIGNMENTS_PROJECT
        FOREIGN KEY (ProjectId)
        REFERENCES PROJECTS (ProjectId),

    CONSTRAINT CHK_ASSIGNMENTS_HOURS CHECK (HoursWorked > 0)
);
GO


CREATE TABLE DEPENDENTS
(
    EmployeeId VARCHAR(5),
    DependentId VARCHAR(5),
    LastName NVARCHAR(20),
    FirstName NVARCHAR(40),
    Gender NVARCHAR(10),
    BirthDate DATE,
    Relationship NVARCHAR(20),

    CONSTRAINT PK_DEPENDENTS PRIMARY KEY (EmployeeId, DependentId),

    CONSTRAINT FK_DEPENDENTS_EMPLOYEE
        FOREIGN KEY (EmployeeId)
        REFERENCES EMPLOYEES (EmployeeId),

    CONSTRAINT CHK_DEPENDENTS_GENDER CHECK (Gender IN (N'Male', N'Female'))
);
GO