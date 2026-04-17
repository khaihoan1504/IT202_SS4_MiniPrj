CREATE DATABASE MiniPrj;
USE MiniPrj;

-- Tạo bảng
CREATE TABLE Students (
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_fullname VARCHAR(50) NOT NULL,
    student_dob DATE NOT NULL,
    student_email VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Courses (
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(255) NOT NULL,
    course_description TEXT NOT NULL,
    course_total_day INT NOT NULL
);

CREATE TABLE Teachers (
	teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_fullname VARCHAR(50) NOT NULL,
    teacher_email VARCHAR(50) NOT NULL UNIQUE,
    course_id INT NOT NULL,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Enrollment (
	student_id INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students (student_id),
    course_id INT NOT NULL,
    FOREIGN KEY (course_id) REFERENCES Courses (course_id),
    PRIMARY KEY (student_id, course_id),
    registration_date DATE NOT NULL
);

CREATE TABLE Score (
	student_id INT NOT NULL, 
    course_id INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students (student_id),
    FOREIGN KEY (course_id) REFERENCES Courses (course_id),
	mid_term DECIMAL(4,2) NOT NULL CHECK (0 <= mid_term AND mid_term <= 10),
    end_of_term DECIMAL(4,2) NOT NULL CHECK (0 <= end_of_term AND end_of_term <= 10)
);

-- Chèn dữ liệu
-- 1. Thêm ít nhất 5 khóa học
INSERT INTO Courses (course_name, course_description, course_total_day) VALUES 
('Lập trình C nâng cao', 'Cấu trúc dữ liệu và giải thuật cơ bản', 15),
('Thiết kế Web cơ bản', 'Học HTML, CSS và làm quen với Bootstrap', 12),
('Quản trị hệ thống Linux', 'Cài đặt và cấu hình Linux Mint', 10),
('Cơ sở dữ liệu MySQL', 'Thiết kế hệ thống và truy vấn dữ liệu', 18),
('Phát triển ứng dụng Mobile', 'Lập trình ứng dụng Android cơ bản', 20);

INSERT INTO Students (student_fullname, student_dob, student_email) VALUES 
('Khải Hoàn', '2005-10-27', 'khaihoan.dev@gmail.com'),
('Nguyễn Minh Anh', '2005-02-15', 'minhanh.ng@gmail.com'),
('Trần Văn Nam', '2004-05-20', 'vannam.tr@gmail.com'),
('Lê Thu Thảo', '2005-12-01', 'thuthao.le@gmail.com'),
('Phạm Quốc Bảo', '2005-08-30', 'quocbao.ph@gmail.com');

INSERT INTO Teachers (teacher_fullname, teacher_email, course_id) VALUES 
('Thầy Nguyễn Văn A', 'vana.teacher@gmail.com', 1),
('Cô Trần Thị B', 'thib.teacher@gmail.com', 2),
('Thầy Lê Văn C', 'vanc.teacher@gmail.com', 3),
('Thầy Phạm Minh D', 'minhd.teacher@gmail.com', 4),
('Cô Hoàng An E', 'ane.teacher@gmail.com', 5);

INSERT INTO Enrollment (student_id, course_id, registration_date) VALUES 
(1, 1, '2026-04-01'), 
(1, 4, '2026-04-02'), 
(2, 2, '2026-04-01'),
(3, 3, '2026-04-05'),
(4, 5, '2026-04-10'),
(5, 1, '2026-04-01');

INSERT INTO Score (student_id, course_id, mid_term, end_of_term) VALUES 
(1, 1, 8.5, 9.0),
(1, 4, 7.0, 8.5),
(2, 2, 9.0, 9.5),
(3, 3, 6.5, 7.0),
(4, 5, 10.0, 9.0),
(5, 1, 7.5, 8.0);

-- Cập nhật
UPDATE Students
SET student_email = 'hoannzey@gmail.com'
WHERE student_id = 1;

UPDATE Courses
SET course_description = 'Hay'
WHERE course_id = 1;

UPDATE Score
SET mid_term = 10
WHERE student_id = 1;

-- Xóa
DELETE FROM Courses WHERE course_id = 1;

DELETE FROM Score WHERE student_id = 1;

-- Truy vấn
SELECT * FROM miniprj.teachers;
SELECT * FROM miniprj.students;
SELECT * FROM miniprj.score;
SELECT * FROM miniprj.enrollment;
SELECT * FROM miniprj.courses;