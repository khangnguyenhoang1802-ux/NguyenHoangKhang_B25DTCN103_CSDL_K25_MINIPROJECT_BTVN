CREATE DATABASE miniproject;
USE miniproject;

CREATE TABLE instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(200) NOT NULL,
    description TEXT,
    lessons_count INT NOT NULL,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES instructor(instructor_id)
);

CREATE TABLE enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    UNIQUE (student_id, course_id)
);

CREATE TABLE result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    UNIQUE (student_id, course_id)
);

INSERT INTO instructor (fullname, email) 
VALUES 	('Nguyễn Văn An', 'an.nv@university.edu.vn'),
		('Trần Thị Bình', 'binh.tt@university.edu.vn'),
		('Lê Quang Cường', 'cuong.lq@university.edu.vn'),
		('Phạm Minh Đức', 'duc.pm@university.edu.vn'),
		('Hoàng Anh Dũng', 'dung.ha@university.edu.vn');

INSERT INTO student (fullname, date_of_birth, email) 
VALUES 	('Lê Văn Nam', '2004-05-15', 'namlv@gmail.com'),
		('Nguyễn Thị Hoa', '2004-08-20', 'hoant@gmail.com'),
		('Trần Minh Tuấn', '2003-12-10', 'tuantm@gmail.com'),
		('Phạm Thu Hà', '2005-02-28', 'hapt@gmail.com'),
		('Đỗ Hoàng Long', '2004-11-05', 'longdh@gmail.com');

INSERT INTO course (course_name, description, lessons_count, instructor_id) 
VALUES 	('Cơ sở dữ liệu', 'Học về SQL và quản trị dữ liệu', 12, 1),
		('Lập trình Java', 'Học ngôn ngữ Java cơ bản đến nâng cao', 15, 2),
		('Web Frontend', 'HTML, CSS và Javascript chuyên sâu', 10, 3),
		('Marketing Online', 'Kỹ năng chạy quảng cáo và SEO', 8, 4),
		('Tiếng Anh giao tiếp', 'Luyện nghe nói trong môi trường công sở', 20, 5);

INSERT INTO enrollment (student_id, course_id, enroll_date) 
VALUES 	(1, 1, '2026-04-01'), 
		(1, 2, '2026-04-02'),
		(2, 1, '2026-04-01'), 
		(3, 3, '2026-04-05'),
		(4, 5, '2026-04-10');

INSERT INTO result (student_id, course_id, midterm_score, final_score) 
VALUES 	(1, 1, 8.5, 9.0),
		(2, 1, 7.0, 8.0),
		(3, 3, 9.0, 10.0);
        
UPDATE student 
SET email = 'nam.newversion@gmail.com' 
WHERE student_id = 1;

UPDATE course 
SET description = 'Học SQL nâng cao và tối ưu truy vấn' 
WHERE course_id = 1;

UPDATE result 
SET final_score = 9.5 
WHERE student_id = 1 AND course_id = 1;

DELETE FROM result 
WHERE student_id = 4 AND course_id = 5;

DELETE FROM enrollment 
WHERE student_id = 4 AND course_id = 5;

SELECT * FROM student;

SELECT * FROM instructor;

SELECT * FROM course;

SELECT * FROM enrollment;

SELECT * FROM result;