DROP DATABASE IF EXISTS SchoolDB;
CREATE DATABASE SchoolDB;
USE SchoolDB;


CREATE TABLE teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) CHECK (salary >= 0)
);

CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other')
);

CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    date DATE,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A', 1000),
('Tran Thi B', 1200),
('Le Van C', 1100);

-- 6 khóa học ban đầu
INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('IT Basic', 1, 3, 500),
('Advanced IT', 1, 4, 700),
('Database Systems', 2, 3, 600),
('Networking', 2, 3, 550),
('Math Fundamentals', 3, 2, 400),
('Unassigned Course', NULL, 3, 300),
('Lập trình Web', 1, 3, 800);

-- 10 sinh viên
INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Trinh Hoang Anh', '2007-01-01', 'Male'),
('Tran Giang Long', '2007-02-02', 'Female'),
('Le duc Anh', '2007-03-03', 'Male'),
('Nguyen Bao Viet', '2005-04-04', 'Female'),
('Tran Quoc Dat', '2005-05-05', 'Male'),
('Le Gia Bao', '2007-06-06', 'Female'),
('Nguyen Thanh Long', '2007-07-07', 'Male'),
('Tran Quyet Chien', '2007-08-08', 'Female'),
('Hoang Quoc Bao', '2005-09-09', 'Male'),
('Bui Quang Dat', '2007-10-10', 'Female');

-- 15 lượt đăng ký ban đầu
INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1,1,'2025-01-01',8.5),
(2,1,'2025-01-02',7.0),
(3,2,'2025-01-03',9.0),
(4,2,'2025-01-04',NULL),
(5,3,'2025-01-05',6.5),
(6,3,'2025-01-06',7.5),
(7,4,'2025-01-07',8.0),
(8,4,'2025-01-08',NULL),
(9,5,'2025-01-09',9.5),
(10,5,'2025-01-10',8.0),
(1,6,'2025-01-11',7.5),
(2,6,'2025-01-12',6.0),
(3,1,'2025-01-13',8.0),
(4,3,'2025-01-14',7.0),
(5,2,'2025-01-15',9.0),
(1,7,'2025-02-01',9.0),
(2,7,'2025-02-02',8.5),
(3,7,'2025-02-03',7.0),
(4,7,'2025-02-04',8.0);

-- Khóa học + giảng viên (kể cả chưa có GV)
SELECT 
    c.id AS course_id,
    c.course_name,
    t.full_name AS teacher_name
FROM courses c
LEFT JOIN teachers t 
    ON c.teacher_id = t.id;

-- Sinh viên sinh năm 2005
SELECT *
FROM students
WHERE YEAR(date_of_birth) = 2005;

-- Bảng điểm môn "Lập trình Web"
SELECT 
    s.id AS student_id,
    s.full_name,
    e.score
FROM enrollments e
JOIN students s 
    ON e.student_id = s.id
JOIN courses c 
    ON e.course_id = c.id
WHERE c.course_name = 'Lập trình Web'
ORDER BY e.score DESC;

-- Báo cáo tổng hợp toàn trung tâm
SELECT 
    s.full_name AS student_name,
    c.course_name,
    t.full_name AS teacher_name
FROM enrollments e
JOIN students s 
    ON e.student_id = s.id
JOIN courses c 
    ON e.course_id = c.id
LEFT JOIN teachers t 
    ON c.teacher_id = t.id;