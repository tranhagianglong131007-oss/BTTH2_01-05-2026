DROP DATABASE edu_pro;
CREATE DATABASE edu_pro;

USE edu_pro;

-- tao bang teacher
CREATE TABLE Teacher(
	teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(250) NOT NULL
);

-- tao bang khoa hoc
CREATE TABLE Courses(
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(250) NOT NULL,
    teacher_id INT,
    FOREIGN KEY(teacher_id) REFERENCES Teacher(teacher_id)
);

-- tao bang student
CREATE TABLE Students(
	student_id VARCHAR(10) PRIMARY KEY,
    student_name VARCHAR(250) NOT NULL,
    birth_date DATE
);

-- tao bang enrollment
CREATE TABLE Enrollments(
	enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(10),
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- tao bang score
CREATE TABLE Score(
	score_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT,
    exam_score DECIMAL(4,2),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
);

-- chen du lieu mau
-- Giảng viên
INSERT INTO Teacher(teacher_name) 
VALUES
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C');

-- Khóa học
INSERT INTO Courses (course_name, teacher_id) 
VALUES
('Lập trình Web', 1),
('Cơ sở dữ liệu', 2),
('Thiết kế UI/UX', NULL),
('Python cơ bản', 3);

-- Sinh viên
INSERT INTO Students (student_id, student_name, birth_date) 
VALUES
('SV001', 'Nguyễn Minh Anh', '2005-03-10'),
('SV002', 'Trần Quốc Bảo', '2004-07-21'),
('SV003', 'Lê Thu Hà', '2005-11-05'),
('SV004', 'Phạm Văn Nam', '2003-01-15');

-- Đăng ký học
INSERT INTO Enrollments (student_id, course_id) 
VALUES
('SV001', 1),
('SV002', 1),
('SV003', 2),
('SV001', 2),
('SV004', 4);

-- Điểm
INSERT INTO Score (enrollment_id, exam_score) 
VALUES
(1, 8.5),
(2, 7.0),
(3, 9.0),
(4, 6.5),
(5, 8.0);

-- in danh sach
SELECT 
    c.course_name,
    t.teacher_name
FROM Courses c
LEFT JOIN Teacher t 
ON c.teacher_id = t.teacher_id;

-- tim danh sach sinh vien sinh nam 2005
SELECT *
FROM Students
WHERE YEAR(birth_date) = '2005';

-- in ra bao cao tong hop
SELECT 
    s.student_name,
    c.course_name,
    t.teacher_name
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
LEFT JOIN Teacher t ON c.teacher_id = t.teacher_id;

-- in ra bang diem
SELECT 
    s.student_name,
    s.student_id,
    sc.exam_score
FROM Score sc
JOIN Enrollments e ON sc.enrollment_id = e.enrollment_id
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Lập trình Web'
ORDER BY sc.exam_score DESC;