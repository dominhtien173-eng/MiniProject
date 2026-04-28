DROP DATABASE IF EXISTS OnlineLearning;
CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birthday DATE,
    email VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE Teacher (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(255) NOT NULL,
    description TEXT,
    total_sessions INT,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enroll_date DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Score (
    student_id INT,
    course_id INT,
    mid_score DECIMAL(3,1),
    final_score DECIMAL(3,1),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id) 
        REFERENCES Enrollment(student_id, course_id)
);

INSERT INTO Student (full_name, birthday, email) VALUES
('Nguyen Van A', '2000-01-01', 'a@gmail.com'),
('Tran Thi B', '2001-02-02', 'b@gmail.com'),
('Le Van C', '2000-03-03', 'c@gmail.com'),
('Pham Thi D', '2002-04-04', 'd@gmail.com'),
('Hoang Van E', '2001-05-05', 'e@gmail.com');

INSERT INTO Teacher (full_name, email) VALUES
('Teacher A', 't1@gmail.com'),
('Teacher B', 't2@gmail.com'),
('Teacher C', 't3@gmail.com'),
('Teacher D', 't4@gmail.com'),
('Teacher E', 't5@gmail.com');

INSERT INTO Course (course_name, description, total_sessions, teacher_id) VALUES
('SQL Basic', 'Learn SQL', 20, 1),
('Java Core', 'Learn Java', 25, 2),
('Web Dev', 'HTML CSS JS', 30, 3),
('Python', 'Python basic', 15, 4),
('Data Analysis', 'Analyze data', 20, 5);

INSERT INTO Enrollment VALUES
(1,1,'2024-01-01'),
(1,2,'2024-01-02'),
(2,1,'2024-01-03'),
(3,3,'2024-01-04'),
(4,4,'2024-01-05');

INSERT INTO Score VALUES
(1,1,8,9),
(1,2,7,8),
(2,1,6,7),
(3,3,9,9),
(4,4,5,6);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'SQL nâng cao'
WHERE course_id = 1;

UPDATE Score
SET final_score = 10
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Score
WHERE student_id = 4 AND course_id = 4;

DELETE FROM Enrollment
WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Score;