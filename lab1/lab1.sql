create databse iti_grading_db;

use iti_grading_db;

create table track( track_id INT AUTO_INCREMENT, track_name VARCHAR(100)
NOT NULL, PRIMARY KEY(track_id) );

create table student( student_id INT AUTO_INCREMENT, student_name VARCHAR(100) NOT NULL, gender ENUM('Male', 'Female') NOT NULL, email VARCHAR(255), address VARCHAR(255), track_id INT NOT NULL, PRIMARY KEY(student_id), FOREIGN KEY(track_id) REFERENCES track(track_id) ON DELETE RESTRICT ON UPDATE CASCADE );

create table course( course_id INT AUTO_INCREMENT , course_name VARCHAR(150) NOT NULL, description TEXT,  max_score DECIMAL(5,2) NOT NULL, PRIMARY KEY
course_id) );

create table track_course( track_id INT, course_id INT, PRIMARY KEY(course_id,track_id), FOREIGN KEY(track_id) REFERENCES track(track_id) ON DELETE CASCADE ON UPDATE CASCADE, FOREIGN KEY(course_id) REFERENCES course(course_id) ON D
ELETE CASCADE ON UPDATE CASCADE);

create table student_phone( student_id INT, phone_number CHAR(11), PRIMARY KEY(student_id, phone_number), FOREIGN KEY(student_id) REFERENCES student(student_id) ON DELETE CASCADE ON UPDATE CASCADE);

create table exam( exam_id INT AUTO_INCREMENT, exam_date DATE NOT NULL, score DECIMAL(5,2) NOT NULL, student_id INT NOT NULL, course_id INT NOT NULL,  PRIMARY KEY(exam_id), FOREIGN KEY(student_id) REFERENCES student(student_id) ON DELETE CASCADE ON UPDATE CASCADE, FOREIGN KEY(course_id) REFERENCES course(course_id) ON DELETE CASCADE ON UPDATE CASCADE, CHECK(score>=0 AND score<=100);

INSERT INTO track (track_name)
VALUES
('Open Source Applications'),
('Embedded Systems'),
('Web Development'),
('Network Administration'),
('Database Administration');


INSERT INTO student
(student_name, gender, email, address, track_id)
VALUES
('Ahmed Mohamed', 'Male', 'ahmed@gmail.com', 'Minya', 1),
('Mariam Ali', 'Female', 'mariam@gmail.com', 'Cairo', 2),
('Omar Hassan', 'Male', 'omar@gmail.com', 'Alexandria', 1),
('Nour Ahmed', 'Female', 'nour@gmail.com', 'Giza', 3),
('Youssef Khaled', 'Male', 'youssef@gmail.com', 'Minya', 4);


INSERT INTO course
(course_name, description, max_score)
VALUES
('Database Fundamentals', 'Introduction to relational databases and SQL', 100),
('Linux Administration', 'Linux commands and system administration', 100),
('C Programming', 'Fundamentals of C programming', 100),
('Computer Networks', 'Networking concepts and protocols', 100),
('Web Development', 'HTML, CSS and JavaScript fundamentals', 100);


INSERT INTO track_course (track_id, course_id)
VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 5),
(4, 4);


INSERT INTO student_phone (student_id, phone_number)
VALUES
(1, '01012345678'),
(2, '01112345678'),
(3, '01212345678'),
(4, '01512345678'),
(5, '01098765432');


INSERT INTO exam
(exam_date, score, student_id, course_id)
VALUES
('2026-01-10', 95.50, 1, 1),
('2026-01-12', 87.00, 2, 3),
('2026-01-15', 78.50, 3, 1),
('2026-01-18', 92.00, 4, 5),
('2026-01-20', 88.75, 5, 4);

