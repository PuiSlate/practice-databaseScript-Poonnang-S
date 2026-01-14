START TRANSACTION;

DROP TABLE IF EXISTS students, courses, enrollments;

CREATE TABLE students (
student_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL
);

CREATE TABLE courses (
course_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
course_name VARCHAR(100) NOT NULL,
course_content TEXT NOT NULL
);

CREATE TABLE enrollments (
enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
    );
    
INSERT INTO students 
VALUES (1, 'Alex', 'Jones'), 
(2, 'Alice', 'Howard'), 
(3, 'Bob', 'Smith');

INSERT INTO courses 
VALUES (1, 'Intro to SQL', 'This is the content of Intro to SQL'), 
(2, 'Advanced SQL', 'This is the content of Advanced SQL'), 
(3, 'Intro to JAVA', 'This is the content of Intro to JAVA');

INSERT INTO enrollments (student_id, course_id) 
VALUES (1,1), 
(1,3),
(2,1),
(3,2);
   

ROLLBACK;
