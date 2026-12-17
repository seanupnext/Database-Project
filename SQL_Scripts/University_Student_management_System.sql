create schema university_student_management_system;

use university_student_management_system;

create table Departments (
department_id int auto_increment primary key ,
department_name VARCHAR(50) not null 
)
INSERT INTO Departments (department_name)
VALUES
('Computer Science'),
('Business'),
('Finance'),
('Engineering');

SELECT * FROM Departments;


CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    date_of_birth DATE,
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
);

DESCRIBE Students;

SHOW TABLES;

INSERT INTO Students
(first_name, last_name, email, date_of_birth, department_id)
VALUES
('James', 'Smith', 'james@example.com', '2005-04-12', 1),
('Sarah', 'Johnson', 'sarah@example.com', '2004-08-20', 2),
('Daniel', 'Brown', 'daniel@example.com', '2005-01-15', 3);

SELECT * FROM Students;


INSERT INTO Students
(first_name, last_name, email, date_of_birth, department_id)
VALUES
('David', 'Anderson', 'david@example.com', '2004-03-15', 1),
('Grace', 'Williams', 'grace@example.com', '2005-07-22', 2),
('Kevin', 'Martin', 'kevin@example.com', '2003-11-09', 3),
('Olivia', 'Thomas', 'olivia@example.com', '2004-05-18', 4),
('Brian', 'Jackson', 'brian@example.com', '2005-02-11', 1),
('Sophia', 'White', 'sophia@example.com', '2004-09-27', 2),
('Peter', 'Harris', 'peter@example.com', '2003-12-06', 4);

SELECT * FROM Students;


CREATE TABLE Lecturers (
    lecturer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
);

DESCRIBE Lecturers;


INSERT INTO Lecturers
(first_name, last_name, email, department_id)
VALUES
('Michael', 'Wilson', 'michael@example.com', 1),
('Emily', 'Davis', 'emily@example.com', 2),
('Robert', 'Taylor', 'robert@example.com', 3),
('Jessica', 'Moore', 'jessica@example.com', 4),
('Andrew', 'Clark', 'andrew@example.com', 1);

SELECT * FROM Lecturers;



CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    credits INT NOT NULL,
    department_id INT,
    lecturer_id INT,
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),
    FOREIGN KEY (lecturer_id)
        REFERENCES Lecturers(lecturer_id)
);

DESCRIBE Courses;


INSERT INTO Courses
(course_name, course_code, credits, department_id, lecturer_id)
VALUES
('Introduction to Programming', 'CS101', 6, 1, 1),
('Database Management', 'CS102', 6, 1, 5),
('Business Management', 'BUS101', 5, 2, 2),
('Financial Accounting', 'FIN101', 5, 3, 3),
('Engineering Mathematics', 'ENG101', 6, 4, 4);


SELECT * FROM Courses;


INSERT INTO Students
(first_name, last_name, email, date_of_birth, department_id)
VALUES
('Ethan', 'Walker', 'ethan@egmail.com', '2005-06-14', 1),
('Isabella', 'Hall', 'isabella@gmail.com', '2004-02-19', 2),
('Noah', 'Allen', 'noah@gmail.com', '2005-10-08', 3),
('Mia', 'Young', 'mia@gmail.com', '2004-07-23', 4),
('Lucas', 'King', 'lucas@gmail.com', '2003-12-11', 1),
('Amelia', 'Right', 'amelia@gmail.com', '2005-03-05', 2),
('Mason', 'Scott', 'mason@gmail.com', '2004-11-17', 3),
('Charlotte', 'Green', 'charlotte@gmail.com', '2005-01-29', 4),
('Benjamin', 'Baker', 'benjamin@gmail.com', '2003-08-16', 1),
('Ava', 'Adams', 'ava@gmail.com', '2004-04-21', 2),
('Henry', 'Nelson', 'henry@gmail.com', '2005-09-12', 3),
('Ella', 'Carter', 'ella@gmail.com.com', '2004-06-30', 4),
('Alexander', 'Mitchell', 'alexander@gmail.com', '2003-05-25', 1),
('Lily', 'Perez', 'lily@gmail.com.com', '2005-12-03', 2),
('Samuel', 'Roberts', 'samuel101@gmail.com', '2004-10-14', 3);

SELECT * FROM Students;


UPDATE Students
SET email = CASE student_id
    WHEN 1 THEN 'james.smith@university.edu'
    WHEN 2 THEN 'sarah.johnson@university.edu'
    WHEN 3 THEN 'daniel.brown@university.edu'
    WHEN 4 THEN 'david.anderson@university.edu'
    WHEN 5 THEN 'grace.williams@university.edu'
    WHEN 6 THEN 'kevin.martin@university.edu'
    WHEN 7 THEN 'olivia.thomas@university.edu'
    WHEN 8 THEN 'brian.jackson@university.edu'
    WHEN 9 THEN 'sophia.white@university.edu'
    WHEN 10 THEN 'peter.harris@university.edu'
    WHEN 11 THEN 'ethan.walker@university.edu'
    WHEN 12 THEN 'isabella.hall@university.edu'
    WHEN 13 THEN 'noah.allen@university.edu'
    WHEN 14 THEN 'mia.young@university.edu'
    WHEN 15 THEN 'lucas.king@university.edu'
    WHEN 16 THEN 'amelia.wright@university.edu'
    WHEN 17 THEN 'mason.scott@university.edu'
    WHEN 18 THEN 'charlotte.green@university.edu'
    WHEN 19 THEN 'benjamin.baker@university.edu'
    WHEN 20 THEN 'ava.adams@university.edu'
    WHEN 21 THEN 'henry.nelson@university.edu'
    WHEN 22 THEN 'ella.carter@university.edu'
    WHEN 23 THEN 'alexander.mitchell@university.edu'
    WHEN 24 THEN 'lily.perez@university.edu'
    WHEN 25 THEN 'samuel.roberts@university.edu'
END
WHERE student_id BETWEEN 1 AND 25;

SELECT student_id, first_name, last_name, email
FROM Students
ORDER BY student_id;


UPDATE Lecturers
SET email = CASE lecturer_id
    WHEN 1 THEN 'michael.wilson@university.edu'
    WHEN 2 THEN 'emily.davis@university.edu'
    WHEN 3 THEN 'robert.taylor@university.edu'
    WHEN 4 THEN 'jessica.moore@university.edu'
    WHEN 5 THEN 'andrew.clark@university.edu'
END
WHERE lecturer_id BETWEEN 1 AND 5;

SELECT * FROM Lecturers;


CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    semester VARCHAR(20) NOT NULL,
    academic_year VARCHAR(20) NOT NULL,
    status VARCHAR(20) DEFAULT 'Enrolled',

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id),

    UNIQUE (student_id, course_id, semester, academic_year)
);

DESCRIBE Enrollments;


INSERT INTO Enrollments
(student_id, course_id, enrollment_date, semester, academic_year, status)
VALUES

-- James Smith (Student 1)
(1, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(1, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(1, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Sarah Johnson (Student 2)
(2, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(2, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(2, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Daniel Brown (Student 3)
(3, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(3, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(3, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- David Anderson (Student 4)
(4, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(4, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(4, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Grace Williams (Student 5)
(5, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(5, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(5, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled');


SELECT * FROM Enrollments;


INSERT INTO Enrollments
(student_id, course_id, enrollment_date, semester, academic_year, status)
VALUES

-- Kevin Martin (Student 6)
(6, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(6, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(6, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Olivia Thomas (Student 7)
(7, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(7, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(7, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Brian Jackson (Student 8)
(8, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(8, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(8, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Sophia White (Student 9)
(9, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(9, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(9, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Peter Harris (Student 10)
(10, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(10, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(10, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled');

SELECT * FROM Enrollments;

INSERT INTO Enrollments
(student_id, course_id, enrollment_date, semester, academic_year, status)
VALUES

-- Ethan Walker (Student 11)
(11, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(11, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(11, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Isabella Hall (Student 12)
(12, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(12, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(12, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Noah Allen (Student 13)
(13, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(13, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(13, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Mia Young (Student 14)
(14, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(14, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(14, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Lucas King (Student 15)
(15, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(15, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(15, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled');

SELECT * FROM Enrollments;

INSERT INTO Enrollments
(student_id, course_id, enrollment_date, semester, academic_year, status)
VALUES

-- Mason Scott (Student 16)
(16, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(16, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(16, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Charlotte Green (Student 17)
(17, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(17, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(17, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Benjamin Baker (Student 18)
(18, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(18, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(18, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Ava Adams (Student 19)
(19, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(19, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(19, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

-- Henry Nelson (Student 20)
(20, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(20, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(20, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled');

SELECT * FROM Enrollments;

INSERT INTO Enrollments
(student_id, course_id, enrollment_date, semester, academic_year, status)
VALUES
(21, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(21, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(21, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

(22, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(22, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(22, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

(23, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(23, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(23, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

(24, 2, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(24, 4, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(24, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),

(25, 1, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(25, 3, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled'),
(25, 5, '2026-10-01', 'Semester 1', '2026/2027', 'Enrolled');

SELECT * FROM Enrollments;


CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id)
);

DESCRIBE Payments;


INSERT INTO Payments
(student_id, amount, payment_date, payment_method, payment_status)
VALUES
(1, 3000.00, '2026-10-01', 'Bank Transfer', 'Paid'),
(2, 1500.00, '2026-10-02', 'Credit Card', 'Partial'),
(3, 3000.00, '2026-10-03', 'Bank Transfer', 'Paid'),
(4, 750.00, '2026-10-04', 'Debit Card', 'Partial'),
(5, 3000.00, '2026-10-05', 'Bank Transfer', 'Paid'),
(6, 2000.00, '2026-10-06', 'Credit Card', 'Partial'),
(7, 3000.00, '2026-10-07', 'Bank Transfer', 'Paid'),
(8, 0.00, '2026-10-08', 'Bank Transfer', 'Pending'),
(9, 2500.00, '2026-10-09', 'Debit Card', 'Partial'),
(10, 3000.00, '2026-10-10', 'Bank Transfer', 'Paid'),
(11, 3000.00, '2026-10-11', 'Credit Card', 'Paid'),
(12, 0.00, '2026-10-12', 'Bank Transfer', 'Pending'),
(13, 3000.00, '2026-10-13', 'Bank Transfer', 'Paid'),
(14, 1800.00, '2026-10-14', 'Debit Card', 'Partial'),
(15, 3000.00, '2026-10-15', 'Bank Transfer', 'Paid'),
(16, 3000.00, '2026-10-16', 'Credit Card', 'Paid'),
(17, 0.00, '2026-10-17', 'Bank Transfer', 'Pending'),
(18, 3000.00, '2026-10-18', 'Bank Transfer', 'Paid'),
(19, 1500.00, '2026-10-19', 'Debit Card', 'Partial'),
(20, 3000.00, '2026-10-20', 'Bank Transfer', 'Paid'),
(21, 3000.00, '2026-10-21', 'Credit Card', 'Paid'),
(22, 3000.00, '2026-10-22', 'Bank Transfer', 'Paid'),
(23, 2200.00, '2026-10-23', 'Debit Card', 'Partial'),
(24, 3000.00, '2026-10-24', 'Bank Transfer', 'Paid'),
(25, 3000.00, '2026-10-25', 'Credit Card', 'Paid');

SELECT * FROM Payments
ORDER BY student_id;


CREATE TABLE Grades (
    grade_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    marks DECIMAL(5,2) NOT NULL,
    letter_grade VARCHAR(2) NOT NULL,
    assessment_type VARCHAR(30) NOT NULL,
    grade_date DATE NOT NULL,

    FOREIGN KEY (enrollment_id)
        REFERENCES Enrollments(enrollment_id),

    UNIQUE (enrollment_id, assessment_type),

    CHECK (marks >= 0 AND marks <= 100)
);

DESCRIBE Grades;

CREATE TABLE Attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id),
    UNIQUE (enrollment_id, attendance_date)
);

DESCRIBE Attendance;

CREATE TABLE Classrooms (
    classroom_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(20) NOT NULL UNIQUE,
    building VARCHAR(50) NOT NULL,
    capacity INT NOT NULL
);

DESCRIBE Classrooms;

ALTER TABLE Courses
ADD COLUMN classroom_id INT,
ADD CONSTRAINT fk_courses_classroom
FOREIGN KEY (classroom_id)
REFERENCES Classrooms(classroom_id);

DESCRIBE Courses;

INSERT INTO Classrooms (room_number, building, capacity)
VALUES
('A101', 'Main Building', 40),
('A102', 'Main Building', 35),
('B201', 'Business Building', 50),
('C301', 'Technology Building', 45),
('D401', 'Engineering Building', 30);

SELECT * FROM Classrooms;


UPDATE Courses
SET classroom_id = CASE course_id
    WHEN 1 THEN 1
    WHEN 2 THEN 4
    WHEN 3 THEN 3
    WHEN 4 THEN 2
    WHEN 5 THEN 5
END
WHERE course_id BETWEEN 1 AND 5;


SELECT * FROM Courses;

SELECT
    Courses.course_name,
    Classrooms.room_number,
    Classrooms.building,
    Classrooms.capacity
FROM Courses
JOIN Classrooms
    ON Courses.classroom_id = Classrooms.classroom_id;


INSERT INTO Grades
(enrollment_id, marks, letter_grade, assessment_type, grade_date)
VALUES
(1, 85.00, 'A', 'Final Exam', '2026-12-01'),
(2, 72.00, 'B', 'Final Exam', '2026-12-01'),
(3, 91.00, 'A', 'Final Exam', '2026-12-01'),
(4, 68.00, 'C', 'Final Exam', '2026-12-01'),
(5, 77.00, 'B', 'Final Exam', '2026-12-01'),
(6, 88.00, 'A', 'Final Exam', '2026-12-01'),
(7, 64.00, 'C', 'Final Exam', '2026-12-01'),
(8, 95.00, 'A', 'Final Exam', '2026-12-01'),
(9, 73.00, 'B', 'Final Exam', '2026-12-01'),
(10, 81.00, 'A', 'Final Exam', '2026-12-01'),
(11, 59.00, 'D', 'Final Exam', '2026-12-01'),
(12, 86.00, 'A', 'Final Exam', '2026-12-01'),
(13, 70.00, 'B', 'Final Exam', '2026-12-01'),
(14, 92.00, 'A', 'Final Exam', '2026-12-01'),
(15, 55.00, 'D', 'Final Exam', '2026-12-01');


SELECT * FROM Grades;


INSERT INTO Grades
(enrollment_id, marks, letter_grade, assessment_type, grade_date)
VALUES
(16, 78.00, 'B', 'Final Exam', '2026-12-01'),
(17, 89.00, 'A', 'Final Exam', '2026-12-01'),
(18, 66.00, 'C', 'Final Exam', '2026-12-01'),
(19, 94.00, 'A', 'Final Exam', '2026-12-01'),
(20, 71.00, 'B', 'Final Exam', '2026-12-01'),
(21, 83.00, 'A', 'Final Exam', '2026-12-01'),
(22, 57.00, 'D', 'Final Exam', '2026-12-01'),
(23, 76.00, 'B', 'Final Exam', '2026-12-01'),
(24, 90.00, 'A', 'Final Exam', '2026-12-01'),
(25, 62.00, 'C', 'Final Exam', '2026-12-01'),
(26, 87.00, 'A', 'Final Exam', '2026-12-01'),
(27, 74.00, 'B', 'Final Exam', '2026-12-01'),
(28, 96.00, 'A', 'Final Exam', '2026-12-01'),
(29, 69.00, 'C', 'Final Exam', '2026-12-01'),
(30, 82.00, 'A', 'Final Exam', '2026-12-01');

SELECT COUNT(*) AS total_grades
FROM Grades;


INSERT INTO Grades
(enrollment_id, marks, letter_grade, assessment_type, grade_date)
VALUES
(31, 84.00, 'A', 'Final Exam', '2026-12-01'),
(32, 67.00, 'C', 'Final Exam', '2026-12-01'),
(33, 93.00, 'A', 'Final Exam', '2026-12-01'),
(34, 75.00, 'B', 'Final Exam', '2026-12-01'),
(35, 88.00, 'A', 'Final Exam', '2026-12-01'),
(36, 61.00, 'C', 'Final Exam', '2026-12-01'),
(37, 79.00, 'B', 'Final Exam', '2026-12-01'),
(38, 97.00, 'A', 'Final Exam', '2026-12-01'),
(39, 72.00, 'B', 'Final Exam', '2026-12-01'),
(40, 86.00, 'A', 'Final Exam', '2026-12-01'),
(41, 58.00, 'D', 'Final Exam', '2026-12-01'),
(42, 90.00, 'A', 'Final Exam', '2026-12-01'),
(43, 69.00, 'C', 'Final Exam', '2026-12-01'),
(44, 82.00, 'A', 'Final Exam', '2026-12-01'),
(45, 76.00, 'B', 'Final Exam', '2026-12-01');

SELECT COUNT(*) AS total_grades
FROM Grades;


SELECT COUNT(*) AS total_grades
FROM Grades;

INSERT INTO Grades
(enrollment_id, marks, letter_grade, assessment_type, grade_date)
VALUES
(61, 88.00, 'A', 'Final Exam', '2026-12-01'),
(62, 73.00, 'B', 'Final Exam', '2026-12-01'),
(63, 96.00, 'A', 'Final Exam', '2026-12-01'),
(64, 65.00, 'C', 'Final Exam', '2026-12-01'),
(65, 82.00, 'A', 'Final Exam', '2026-12-01'),
(66, 79.00, 'B', 'Final Exam', '2026-12-01'),
(67, 91.00, 'A', 'Final Exam', '2026-12-01'),
(68, 57.00, 'D', 'Final Exam', '2026-12-01'),
(69, 85.00, 'A', 'Final Exam', '2026-12-01'),
(70, 70.00, 'B', 'Final Exam', '2026-12-01'),
(71, 93.00, 'A', 'Final Exam', '2026-12-01'),
(72, 68.00, 'C', 'Final Exam', '2026-12-01'),
(73, 87.00, 'A', 'Final Exam', '2026-12-01'),
(74, 76.00, 'B', 'Final Exam', '2026-12-01'),
(75, 98.00, 'A', 'Final Exam', '2026-12-01');

SELECT COUNT(*) AS total_grades
FROM Grades;


INSERT INTO Attendance
(enrollment_id, attendance_date, attendance_status)
VALUES
(1, '2026-11-02', 'Present'),
(2, '2026-11-02', 'Present'),
(3, '2026-11-02', 'Absent'),
(4, '2026-11-02', 'Present'),
(5, '2026-11-02', 'Late'),
(6, '2026-11-02', 'Present'),
(7, '2026-11-02', 'Absent'),
(8, '2026-11-02', 'Present'),
(9, '2026-11-02', 'Present'),
(10, '2026-11-02', 'Late'),
(11, '2026-11-02', 'Present'),
(12, '2026-11-02', 'Absent'),
(13, '2026-11-02', 'Present'),
(14, '2026-11-02', 'Present'),
(15, '2026-11-02', 'Late');

SELECT COUNT(*) AS total_attendance
FROM Attendance;


INSERT INTO Attendance
(enrollment_id, attendance_date, attendance_status)
VALUES
(16, '2026-11-02', 'Present'),
(17, '2026-11-02', 'Late'),
(18, '2026-11-02', 'Present'),
(19, '2026-11-02', 'Absent'),
(20, '2026-11-02', 'Present'),
(21, '2026-11-02', 'Present'),
(22, '2026-11-02', 'Late'),
(23, '2026-11-02', 'Present'),
(24, '2026-11-02', 'Absent'),
(25, '2026-11-02', 'Present'),
(26, '2026-11-02', 'Present'),
(27, '2026-11-02', 'Late'),
(28, '2026-11-02', 'Present'),
(29, '2026-11-02', 'Absent'),
(30, '2026-11-02', 'Present');

SELECT COUNT(*) AS total_attendance
FROM Attendance;

INSERT INTO Attendance
(enrollment_id, attendance_date, attendance_status)
VALUES
(31, '2026-11-02', 'Present'),
(32, '2026-11-02', 'Absent'),
(33, '2026-11-02', 'Present'),
(34, '2026-11-02', 'Late'),
(35, '2026-11-02', 'Present'),
(36, '2026-11-02', 'Present'),
(37, '2026-11-02', 'Absent'),
(38, '2026-11-02', 'Present'),
(39, '2026-11-02', 'Late'),
(40, '2026-11-02', 'Present'),
(41, '2026-11-02', 'Present'),
(42, '2026-11-02', 'Absent'),
(43, '2026-11-02', 'Present'),
(44, '2026-11-02', 'Late'),
(45, '2026-11-02', 'Present');

SELECT COUNT(*) AS total_attendance
FROM Attendance;

INSERT INTO Attendance
(enrollment_id, attendance_date, attendance_status)
VALUES
(46, '2026-11-02', 'Present'),
(47, '2026-11-02', 'Late'),
(48, '2026-11-02', 'Present'),
(49, '2026-11-02', 'Absent'),
(50, '2026-11-02', 'Present'),
(51, '2026-11-02', 'Present'),
(52, '2026-11-02', 'Late'),
(53, '2026-11-02', 'Present'),
(54, '2026-11-02', 'Absent'),
(55, '2026-11-02', 'Present'),
(56, '2026-11-02', 'Present'),
(57, '2026-11-02', 'Late'),
(58, '2026-11-02', 'Present'),
(59, '2026-11-02', 'Absent'),
(60, '2026-11-02', 'Present');


SELECT COUNT(*) AS total_attendance
FROM Attendance;

INSERT INTO Attendance
(enrollment_id, attendance_date, attendance_status)
VALUES
(61, '2026-11-02', 'Present'),
(62, '2026-11-02', 'Absent'),
(63, '2026-11-02', 'Present'),
(64, '2026-11-02', 'Late'),
(65, '2026-11-02', 'Present'),
(66, '2026-11-02', 'Present'),
(67, '2026-11-02', 'Absent'),
(68, '2026-11-02', 'Present'),
(69, '2026-11-02', 'Late'),
(70, '2026-11-02', 'Present'),
(71, '2026-11-02', 'Present'),
(72, '2026-11-02', 'Absent'),
(73, '2026-11-02', 'Present'),
(74, '2026-11-02', 'Late'),
(75, '2026-11-02', 'Present');

SELECT COUNT(*) AS total_attendance
FROM Attendance;

SELECT * FROM Students;

SELECT first_name, last_name, email
FROM Students;

SELECT *
FROM Students
WHERE department_id = 1;


SELECT first_name, last_name, email
FROM Students
ORDER BY last_name ASC;

SELECT *
FROM Grades
WHERE marks > 80;

SELECT *
FROM Grades
WHERE marks > 80
AND letter_grade = 'A';

SELECT *
FROM Grades
WHERE marks < 60
OR letter_grade = 'D';

SELECT *
FROM Grades
WHERE marks BETWEEN 70 AND 90;

SELECT *
FROM Grades
WHERE letter_grade IN ('A', 'B', 'C');

SELECT *
FROM Grades
WHERE letter_grade NOT IN ('A');

SELECT *
FROM Students
LIMIT 5;

SELECT *
FROM Grades
ORDER BY marks DESC
LIMIT 5;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT SUM(amount) AS total_payments
FROM Payments;

SELECT AVG(amount) AS average_payment
FROM Payments;

SELECT MAX(amount) AS highest_payment
FROM Payments;

SELECT MIN(amount) AS lowest_payment
FROM Payments;

SELECT
    department_id,
    COUNT(*) AS total_students
FROM Students
GROUP BY department_id;

SELECT
    Departments.department_name,
    COUNT(Students.student_id) AS total_students
FROM Departments
JOIN Students
    ON Departments.department_id = Students.department_id
GROUP BY Departments.department_name;

SELECT
    Courses.course_name,
    COUNT(Enrollments.student_id) AS total_students
FROM Courses
JOIN Enrollments
    ON Courses.course_id = Enrollments.course_id
GROUP BY Courses.course_name;


SELECT
    Students.first_name,
    Students.last_name,
    Courses.course_name,
    Enrollments.semester,
    Enrollments.academic_year
FROM Students
JOIN Enrollments
    ON Students.student_id = Enrollments.student_id
JOIN Courses
    ON Enrollments.course_id = Courses.course_id
WHERE Courses.course_name = 'Database Management';


SELECT
    Students.first_name,
    Students.last_name,
    Courses.course_name,
    Grades.marks,
    Grades.letter_grade
FROM Students
JOIN Enrollments
    ON Students.student_id = Enrollments.student_id
JOIN Courses
    ON Enrollments.course_id = Courses.course_id
JOIN Grades
    ON Enrollments.enrollment_id = Grades.enrollment_id
ORDER BY Grades.marks DESC;


SELECT
    Courses.course_name,
    ROUND(AVG(Grades.marks), 2) AS average_marks
FROM Courses
JOIN Enrollments
    ON Courses.course_id = Enrollments.course_id
JOIN Grades
    ON Enrollments.enrollment_id = Grades.enrollment_id
GROUP BY Courses.course_name
ORDER BY average_marks DESC;


SELECT
    Students.first_name,
    Students.last_name,
    Payments.amount,
    Payments.payment_status,
    Payments.payment_method
FROM Students
JOIN Payments
    ON Students.student_id = Payments.student_id
WHERE Payments.payment_status IN ('Pending', 'Partial')
ORDER BY Payments.amount DESC;

SELECT
    payment_status,
    COUNT(*) AS number_of_students,
    SUM(amount) AS total_amount
FROM Payments
GROUP BY payment_status
ORDER BY total_amount DESC;

SELECT
    Students.first_name,
    Students.last_name,
    Courses.course_name,
    Grades.marks,
    Grades.letter_grade
FROM Students
JOIN Enrollments
    ON Students.student_id = Enrollments.student_id
JOIN Courses
    ON Enrollments.course_id = Courses.course_id
JOIN Grades
    ON Enrollments.enrollment_id = Grades.enrollment_id
ORDER BY Grades.marks DESC
LIMIT 10;


SELECT
    Students.first_name,
    Students.last_name,
    Payments.amount,
    Payments.payment_status
FROM Students
JOIN Payments
    ON Students.student_id = Payments.student_id
WHERE Payments.payment_status != 'Paid'
ORDER BY Payments.amount DESC;

SELECT
    payment_status,
    COUNT(*) AS number_of_students
FROM Payments
GROUP BY payment_status
ORDER BY number_of_students DESC;

SELECT
    ROUND(AVG(amount), 2) AS average_payment,
    MAX(amount) AS highest_payment,
    MIN(amount) AS lowest_payment
FROM Payments;


UPDATE Students
SET email = 'james.smith.updated@university.edu'
WHERE student_id = 1;

SELECT *
FROM Students
WHERE student_id = 1;

UPDATE Payments
SET payment_status = 'Paid'
WHERE student_id = 2;

DELETE FROM Payments
WHERE student_id = 25;

SELECT *
FROM Payments
WHERE student_id = 25;


SELECT *
FROM Grades
WHERE marks > (
    SELECT AVG(marks)
    FROM Grades
);


SELECT *
FROM Students
WHERE department_id = (
    SELECT department_id
    FROM Departments
    WHERE department_name = 'Computer Science'
);


SELECT *
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Enrollments
    WHERE course_id = 2
);


SHOW TABLES;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'university_student_management_system'
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'university_student_management_system'
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;


SELECT 'Departments' AS table_name, COUNT(*) AS total_records FROM Departments
UNION ALL
SELECT 'Students', COUNT(*) FROM Students
UNION ALL
SELECT 'Lecturers', COUNT(*) FROM Lecturers
UNION ALL
SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL
SELECT 'Enrollments', COUNT(*) FROM Enrollments
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL
SELECT 'Grades', COUNT(*) FROM Grades
UNION ALL
SELECT 'Attendance', COUNT(*) FROM Attendance
UNION ALL
SELECT 'Classrooms', COUNT(*) FROM Classrooms;

INSERT INTO Payments
(student_id, amount, payment_date, payment_method, payment_status)
VALUES
(25, 1500.00, '2026-12-01', 'Bank Transfer', 'Partial');


SELECT 'Departments' AS table_name, COUNT(*) AS total_records FROM Departments
UNION ALL
SELECT 'Students', COUNT(*) FROM Students
UNION ALL
SELECT 'Lecturers', COUNT(*) FROM Lecturers
UNION ALL
SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL
SELECT 'Enrollments', COUNT(*) FROM Enrollments
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL
SELECT 'Grades', COUNT(*) FROM Grades
UNION ALL
SELECT 'Attendance', COUNT(*) FROM Attendance
UNION ALL
SELECT 'Classrooms', COUNT(*) FROM Classrooms;



SELECT *
FROM Students;


SELECT *
FROM Students
WHERE department_id = 1;

SELECT first_name, last_name, email
FROM Students
ORDER BY last_name ASC;


SELECT *
FROM Grades
WHERE marks > 80;

SELECT *
FROM Grades
WHERE marks > 80
AND letter_grade = 'A';

SELECT *
FROM Grades
WHERE marks BETWEEN 70 AND 90;


SELECT *
FROM Grades
WHERE letter_grade IN ('A', 'B', 'C');


SELECT *
FROM Grades
WHERE letter_grade NOT IN ('A');

SELECT *
FROM Students
LIMIT 5;

SELECT *
FROM Grades
ORDER BY marks DESC
LIMIT 5;


SELECT COUNT(*) AS total_students
FROM Students;

SELECT SUM(amount) AS total_payments
FROM Payments;

SELECT AVG(amount) AS average_payment
FROM Payments;


SELECT MAX(amount) AS highest_payment
FROM Payments;

SELECT MIN(amount) AS lowest_payment
FROM Payments;



SELECT
    department_id,
    COUNT(*) AS total_students
FROM Students
GROUP BY department_id;



SELECT
    Departments.department_name,
    COUNT(Students.student_id) AS total_students
FROM Departments
JOIN Students
    ON Departments.department_id = Students.department_id
GROUP BY Departments.department_name;


SELECT
    Courses.course_name,
    Classrooms.room_number,
    Classrooms.building,
    Classrooms.capacity
FROM Courses
JOIN Classrooms
    ON Courses.classroom_id = Classrooms.classroom_id;


SELECT
    Departments.department_name,
    ROUND(AVG(Grades.marks), 2) AS average_marks
FROM Departments
JOIN Students
    ON Departments.department_id = Students.department_id
JOIN Enrollments
    ON Students.student_id = Enrollments.student_id
JOIN Grades
    ON Enrollments.enrollment_id = Grades.enrollment_id
GROUP BY Departments.department_name
ORDER BY average_marks DESC;


SELECT
    Students.student_id,
    Students.first_name,
    Students.last_name,
    Payments.amount,
    Payments.payment_status
FROM Students
JOIN Payments
    ON Students.student_id = Payments.student_id
WHERE Payments.payment_status IN ('Partial', 'Pending')
ORDER BY Payments.payment_status;


SELECT
    payment_status,
    COUNT(*) AS total_records,
    SUM(amount) AS total_amount
FROM Payments
GROUP BY payment_status
ORDER BY total_amount DESC;


SELECT *
FROM Grades
WHERE marks > (
    SELECT AVG(marks)
    FROM Grades
);



SELECT *
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Enrollments
    WHERE course_id = 2
);


SHOW INDEX FROM Students;


SHOW INDEX FROM Enrollments;


SHOW INDEX FROM Grades;


SHOW INDEX FROM Payments;


SHOW INDEX FROM Attendance;


SHOW INDEX FROM Courses;


SHOW INDEX FROM Lecturers;


SHOW INDEX FROM Departments;


SHOW INDEX FROM Classrooms;
