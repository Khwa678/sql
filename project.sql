CREATE DATABASE IF NOT EXISTS university;
USE university;

-- Tables
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    gender ENUM('Male','Female'),
    email VARCHAR(50) UNIQUE
);

CREATE TABLE Professors (
    professor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    email VARCHAR(50) UNIQUE
);

CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    credits INT NOT NULL
);

CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    professor_id INT,
    semester VARCHAR(10),
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    FOREIGN KEY (professor_id) REFERENCES Professors(professor_id)
);

-- Insert data
INSERT INTO Students (name, age, gender, email) VALUES
('Alice', 20, 'Female', 'alice@example.com'),
('Bob', 21, 'Male', 'bob@example.com'),
('Charlie', 22, 'Male', 'charlie@example.com');

INSERT INTO Professors (name, department, email) VALUES
('Dr. Smith', 'Computer Science', 'smith@university.com'),
('Dr. Johnson', 'Mathematics', 'johnson@university.com');

INSERT INTO Courses (course_name, department, credits) VALUES
('Data Structures', 'Computer Science', 4),
('Calculus', 'Mathematics', 3),
('Physics I', 'Physics', 3);

INSERT INTO Enrollments (student_id, course_id, professor_id, semester, grade) VALUES
(1, 1, 1, 'Fall 2025', 'A'),
(1, 2, 2, 'Fall 2025', 'B'),
(2, 1, 1, 'Fall 2025', 'C'),
(3, 3, 2, 'Fall 2025', 'B');
SELECT * FROM Students;
SELECT * FROM Professors;
SELECT * FROM Courses;
SELECT * FROM Enrollments;

select s.name ,AVG(
   case grade
when 'A'then 4 
when 'B'then 3
when 'C'then 2 
when 'D' then 1
else 0 
end
) AS GPA
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
ORDER BY GPA DESC;
SELECT * FROM Students;
SELECT * FROM Professors;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
