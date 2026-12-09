
-- ==========================================
-- SQL PART PROJECT
-- COLLEGE MANAGEMENT SYSTEM
-- ==========================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE College_Management;
drop DATABASE College_Management;
USE College_Management;


-- ==========================================
-- STEP 2: CREATE DEPARTMENTS TABLE
-- ==========================================

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL
);


-- ==========================================
-- STEP 3: CREATE STUDENTS TABLE
-- ==========================================

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    city VARCHAR(100),
    marks INT,
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES Departments(dept_id)
);


-- ==========================================
-- STEP 4: CREATE COURSES TABLE
-- ==========================================

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES Departments(dept_id)
);


-- ==========================================
-- STEP 5: CREATE ENROLLMENTS TABLE
-- ==========================================

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    status VARCHAR(20) DEFAULT 'Active',

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id),

    UNIQUE (student_id, course_id)
);


-- ==========================================
-- STEP 6: INSERT DEPARTMENT RECORDS
-- ==========================================

INSERT INTO Departments
(dept_id, dept_name, location)
VALUES
(1, 'Computer Science', 'Calicut'),
(2, 'Commerce', 'Kannur'),
(3, 'Mathematics', 'Kochi'),
(4, 'Management', 'Thrissur'),
(5, 'Statistics', 'Calicut'),
(6, 'Economics', 'Kozhikode');


-- ==========================================
-- STEP 7: INSERT STUDENT RECORDS
-- ==========================================

INSERT INTO Students
(student_id, student_name, age, gender, city, marks, dept_id)
VALUES
(101, 'Arjun', 21, 'Male', 'Calicut', 85, 1),
(102, 'Meera', 22, 'Female', 'Kochi', 92, 1),
(103, 'Rahul', 20, 'Male', 'Kannur', 67, 2),
(104, 'Anjali', 21, 'Female', 'Thrissur', 78, 2),
(105, 'Fahad', 23, 'Male', 'Malappuram', 55, 3),
(106, 'Sneha', 22, 'Female', 'Calicut', 88, 1),
(107, 'Nikhil', 20, 'Male', 'Kochi', 73, 4),
(108, 'Diya', 21, 'Female', 'Kannur', 95, 5),
(109, 'Akhil', 22, 'Male', 'Kozhikode', 45, 3),
(110, 'Riya', 20, 'Female', 'Calicut', 81, 2),
(111, 'Vishnu', 23, 'Male', 'Thrissur', 62, 4),
(112, 'Amaya', 21, 'Female', 'Kochi', 89, 5),
(113, 'Kiran', 22, 'Male', 'Kannur', 76, 6),
(114, 'Neha', 20, 'Female', 'Malappuram', 69, 6),
(115, 'Sameer', 23, 'Male', 'Calicut', 91, 1),
(116, 'Isha', 21, 'Female', 'Kochi', 84, 2);


-- ==========================================
-- STEP 8: INSERT COURSE RECORDS
-- ==========================================

INSERT INTO Courses
(course_id, course_name, dept_id)
VALUES
(201, 'Python', 1),
(202, 'SQL', 1),
(203, 'Accounting', 2),
(204, 'Business Studies', 2),
(205, 'Statistics', 5),
(206, 'Calculus', 3),
(207, 'Marketing', 4),
(208, 'Data Analytics', 1),
(209, 'Economics', 6),
(210, 'Physics', NULL);


-- ==========================================
-- STEP 9: INSERT ENROLLMENT RECORDS
-- ==========================================

INSERT INTO Enrollments
(enrollment_id, student_id, course_id, enrollment_date, status)
VALUES
(301, 101, 201, '2026-01-05', 'Active'),
(302, 101, 202, '2026-01-06', 'Active'),
(303, 102, 208, '2026-01-07', 'Active'),
(304, 103, 203, '2026-01-08', 'Active'),
(305, 104, 204, '2026-01-09', 'Active'),
(306, 105, 206, '2026-01-10', 'Completed'),
(307, 106, 201, '2026-01-11', 'Active'),
(308, 106, 202, '2026-01-12', 'Active'),
(309, 107, 207, '2026-01-13', 'Active'),
(310, 108, 205, '2026-01-14', 'Active'),
(311, 109, 206, '2026-01-15', 'Completed'),
(312, 110, 203, '2026-01-16', 'Active'),
(313, 111, 207, '2026-01-17', 'Active'),
(314, 112, 205, '2026-01-18', 'Active'),
(315, 113, 209, '2026-01-19', 'Active'),
(316, 114, 209, '2026-01-20', 'Completed'),
(317, 115, 208, '2026-01-21', 'Active'),
(318, 102, 201, '2026-01-22', 'Active'),
(319, 103, 204, '2026-01-23', 'Active'),
(320, 108, 208, '2026-01-24', 'Active'),
(321, 116, 208, '2026-01-30', 'Active');


-- ==========================================
-- STEP 10: VERIFY THE DATABASE
-- ==========================================

SHOW TABLES;

SELECT * FROM Departments;

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Enrollments;
#1. Change Arjun's city from Calicut to Wayanad
update students set city="wayand" where student_name="Arjun";
#2. Update Fahad's marks from 55 to 72
update students set marks=72 where student_name="Fahad";
#3. Change Rahul's Data Analytics enrollment status to Completed

#4.Delete enrollment record with ID 321
delete from Enrollments where enrollment_id=321;
INSERT INTO Students
(student_id, student_name, age, gender, city, marks, dept_id)
VALUES
(117, 'Adithya', 22, 'Male', 'Kannur', 86, 1);
 #5. add email column
 alter table students add column email varchar(100);
 #6,Change age column to TINYINT
 ALTER TABLE Students modify age TINYINT;
 # 8. Rename location to campus_location
 alter table departments rename column location to campus_location;
 # 9Add UNIQUE constraint to email
 alter table students add constraint unique_email unique(email);
 desc students;
 # 10. Create a backup table named Student_Backup containing all records and columns from
#the Students table. 
create table Student_Backup as select * from students;
select* from Student_Backup;
#11. Display the details of students who scored more than 75 marks
select* from students where marks>75;
#12. Display the names and marks of female students who scored more than 80 marks.
select student_name ,marks from students where marks>80 and gender="female";
#13. Display each department ID along with the average marks of its students.
select dept_id,avg(marks) as avg_marks from students group by dept_id;
#14.Display only departments whose average student marks are greater than 75.
SELECT dept_id, AVG(marks) AS average_marks
FROM Students
GROUP BY dept_id
HAVING AVG(marks) > 75;
#.15 Display all student records, starting with the student who obtained the highest marks
select* from students order by marks desc;
USE college_management;

#16.. Display student names along with their respective department name
select s.student_name ,d.dept_name from students s join departments d on s.dept_id = d.dept_id;
 
 # 17. Display all department names and their corresponding course names. Include
# departments without courses and courses without an assigned department
select d.dept_name,c.course_name from departments d left join courses c on d.dept_id = c.dept_id union select d.dept_name,c.course_name from departments d right join courses c on d.dept_id = c.dept_id ;
# 18.. Subquery: Find the names and marks of students who scored higher than the overall
# average marks of all students.
select student_name,marks from students where marks>(  select avg(marks) from students);
# 19. Multi-row subquery: Find the names of students who belong to departments offering
# one or more courses
select student_name from students WHERE dept_id IN (SELECT dept_id FROM Courses WHERE dept_id IS NOT NULL);
# 20
TRUNCATE TABLE Student_Backup;
# 21
DROP TABLE Student_Backup;
