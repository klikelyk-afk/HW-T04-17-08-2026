USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'Academy')
BEGIN
    ALTER DATABASE Academy SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Academy;
END
GO

CREATE DATABASE Academy;
GO

USE Academy;
GO


CREATE TABLE Groups (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(10) NOT NULL UNIQUE CHECK (Name <> ''),
    Year INT NOT NULL CHECK (Year BETWEEN 1 AND 5),
    DepartmentId INT NOT NULL
);

CREATE TABLE Departments (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Financing MONEY NOT NULL DEFAULT 0 CHECK (Financing >= 0),
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK (Name <> ''),
    FacultyId INT NOT NULL
);

CREATE TABLE Faculties (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Financing MONEY NOT NULL DEFAULT 0 CHECK (Financing >= 0),
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK (Name <> '')
);

CREATE TABLE Teachers (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(MAX) NOT NULL CHECK (Name <> ''),
    Salary MONEY NOT NULL CHECK (Salary > 0),
    Surname NVARCHAR(MAX) NOT NULL CHECK (Surname <> '')
);

CREATE TABLE Curators (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(MAX) NOT NULL CHECK (Name <> ''),
    Surname NVARCHAR(MAX) NOT NULL CHECK (Surname <> '')
);

CREATE TABLE GroupsCurators (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    CuratorId INT NOT NULL,
    GroupId INT NOT NULL
);

CREATE TABLE Subjects (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK (Name <> '')
);

CREATE TABLE Lectures (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    LectureRoom NVARCHAR(MAX) NOT NULL CHECK (LectureRoom <> ''),
    SubjectId INT NOT NULL,
    TeacherId INT NOT NULL
);

CREATE TABLE GroupsLectures (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    GroupId INT NOT NULL,
    LectureId INT NOT NULL
);
GO

ALTER TABLE Departments 
    ADD CONSTRAINT FK_Departments_Faculties FOREIGN KEY (FacultyId) REFERENCES Faculties(Id);

ALTER TABLE Groups 
    ADD CONSTRAINT FK_Groups_Departments FOREIGN KEY (DepartmentId) REFERENCES Departments(Id);

ALTER TABLE GroupsCurators 
    ADD CONSTRAINT FK_GroupsCurators_Curators FOREIGN KEY (CuratorId) REFERENCES Curators(Id),
    CONSTRAINT FK_GroupsCurators_Groups FOREIGN KEY (GroupId) REFERENCES Groups(Id);

ALTER TABLE Lectures 
    ADD CONSTRAINT FK_Lectures_Subjects FOREIGN KEY (SubjectId) REFERENCES Subjects(Id),
    CONSTRAINT FK_Lectures_Teachers FOREIGN KEY (TeacherId) REFERENCES Teachers(Id);

ALTER TABLE GroupsLectures 
    ADD CONSTRAINT FK_GroupsLectures_Groups FOREIGN KEY (GroupId) REFERENCES Groups(Id),
    CONSTRAINT FK_GroupsLectures_Lectures FOREIGN KEY (LectureId) REFERENCES Lectures(Id);
GO

INSERT INTO Faculties (Financing, Name) VALUES 
(100000, N'Computer Science'),
(80000, N'Software Engineering');

INSERT INTO Departments (Financing, Name, FacultyId) VALUES 
(50000, N'Software Development', 1),
(30000, N'Cybersecurity', 1),
(40000, N'Web Technologies', 2);

INSERT INTO Groups (Name, Year, DepartmentId) VALUES 
(N'P11', 2, 1),
(N'F22', 5, 2),
(N'CS31', 3, 3);

INSERT INTO Curators (Name, Surname) VALUES 
(N'Іван', N'Петров'),
(N'Олена', N'Сидорова');

INSERT INTO GroupsCurators (CuratorId, GroupId) VALUES 
(1, 1),
(2, 2);

INSERT INTO Teachers (Name, Salary, Surname) VALUES 
(N'Олександр', 2500, N'Шевченко'),
(N'Дмитро', 1800, N'Бойко');

INSERT INTO Subjects (Name) VALUES 
(N'Бази даних'),
(N'Об''єктно-орієнтоване програмування');

INSERT INTO Lectures (LectureRoom, SubjectId, TeacherId) VALUES 
(N'101', 1, 1),
(N'202', 2, 2);

INSERT INTO GroupsLectures (GroupId, LectureId) VALUES 
(1, 1),
(2, 2);
GO

SELECT * FROM Curators;
SELECT * FROM Faculties;
SELECT * FROM Departments;
SELECT * FROM Groups;
SELECT * FROM GroupsCurators;
SELECT * FROM Teachers;
SELECT * FROM Subjects;
SELECT * FROM Lectures;
SELECT * FROM GroupsLectures;