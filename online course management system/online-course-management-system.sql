DROP DATABASE IF EXISTS Online_course_management_system;
CREATE DATABASE Online_course_management_system;
USE Online_course_management_system;

-- Table 1 : Student Detail
CREATE TABLE Students(
	Student_id INT PRIMARY KEY,
    First_name VARCHAR(20),
    Last_name VARCHAR(20),
    Email VARCHAR(255) UNIQUE,
    Registration_date DATE
    );

-- Table 2 : Instructor Detail
CREATE TABLE Instructors(
	Instructor_id INT PRIMARY KEY,
    First_name VARCHAR(20),
    Last_name VARCHAR(20),
    Email VARCHAR(100) UNIQUE,
    Specialization VARCHAR(100)
    );
    
-- Table 3 : Courses Detail
CREATE TABLE Courses(
	Course_id INT PRIMARY KEY,
	Course_name VARCHAR(100),
	Description VARCHAR(100),
	Instructor_id INT,
	Price INT,
	FOREIGN KEY (Instructor_id) REFERENCES Instructors(Instructor_id)
	);

-- Table 4 : Lessons Detail
CREATE TABLE Lessons(
   Lesson_id INT PRIMARY KEY,
   Course_id INT,
   Lesson_title VARCHAR(100),
   Content VARCHAR(100),
   Duration_minutes INT,
   FOREIGN KEY (Course_id) REFERENCES Courses(Course_id)
   );
   
-- Table 5 : Enrollments Detail
CREATE TABLE Enrollments(
   Enrollment_id INT PRIMARY KEY,
   Student_id INT,
   Course_id INT,
   Enrollment_date DATETIME,
   STATUS ENUM('Active' , 'Dropped' , 'Completed'),
   FOREIGN KEY (Student_id) REFERENCES Students(Student_id),
   FOREIGN KEY (Course_id) REFERENCES Courses(Course_id)
   );
   
-- Table 6 : Certificates Detail
CREATE TABLE Certifactes(
   Certificate_id INT PRIMARY KEY,
   Student_id INT,
   Course_id INT,
   Issue_date DATETIME,
   FOREIGN KEY (Student_id) REFERENCES Students(Student_id),
   FOREIGN KEY (Course_id) REFERENCES Courses(Course_id)
   );

-- Data insertion into Students Table
INSERT INTO Students(Student_id, First_name, Last_name, Email, Registration_date)
VALUES
(01, "Fawad", "Khan", "abc@gmail.com", "2025-01-02"),
(02, "Ali", "Amjid", "xyz@gmail.com", "2025-01-03"),
(03, "Hamza", "Rehman", "hamza@gmail.com", "2025-01-11"),
(04, "Misbah", "Ullah", "misbah@gmail.com", "2025-01-13"),
(05, "Abid", "Ullah", "abid@gmail.com", "2025-01-19"),
(06, "Faheem", "Khan", "faheem@gmail.com", "2025-01-25"),
(07, "Saad", "Ali", "saad@gmail.com", "2025-01-29"),
(08, "Hammad", "Ali", "hammad@gmail.com", "2025-02-01"),
(09, "Azkar", "Ullah", "azkar@gmail.com", "2025-02-13"),
(10, "Omar", "ALi", "omar@gmail.com", "2025-03-10");

-- Data Insertion into Instructors Table
INSERT INTO Instructors (Instructor_id, First_name, Last_name, Email, Specialization)
VALUES
(11, 'Ayesha', 'Khan', 'ayesha.khan@example.com', 'Data Science'),
(12, 'Hassan', 'Malik', 'hassan.malik@example.com', 'Machine Learning'),
(13, 'Sara', 'Ahmed', 'sara.ahmed@example.com', 'Cybersecurity'),
(14, 'Usman', 'Raza', 'usman.raza@example.com', 'Web Development'),
(15, 'Fatima', 'Shah', 'fatima.shah@example.com', 'Artificial Intelligence'),
(16, 'Bilal', 'Hussain', 'bilal.hussain@example.com', 'Cloud Computing'),
(17, 'Zara', 'Sheikh', 'zara.sheikh@example.com', 'UI/UX Design'),
(18, 'Ali', 'Khalid', 'ali.khalid@example.com', 'Mobile App Development'),
(19, 'Mariam', 'Iqbal', 'mariam.iqbal@example.com', 'Blockchain'),
(20, 'Omar', 'Nadeem', 'omar.nadeem@example.com', 'Database Management');

-- Data insertion into courses table
INSERT INTO Courses (Course_id, Course_name, Description, Instructor_id, Price) 
VALUES
(101, 'Introduction to Data Science', 'Learn the basics of data analysis and visualization.', 11, 15000),
(102, 'Machine Learning Fundamentals', 'Supervised and unsupervised learning concepts.', 12, 20000),
(103, 'Cybersecurity Essentials', 'Protect systems and data from digital threats.', 13, 18000),
(104, 'Full Stack Web Development', 'Frontend and backend development with databases.', 14, 22000),
(105, 'Artificial Intelligence Basics', 'Overview of AI concepts and applications.', 15, 25000),
(106, 'Cloud Computing with AWS', 'Deploy and manage applications on AWS cloud.', 16, 21000),
(107, 'UI/UX Design Principles', 'Design user-friendly and visually appealing interfaces.', 17, 14000),
(108, 'Blockchain Development', 'Create decentralized applications on blockchain.', 19, 23000),
(109, 'Mobile App Development with Flutter', 'Build cross-platform mobile apps using Flutter.', 18, 20000),
(110, 'Advanced Machine Learning', 'Deep dive into neural networks and advanced models.', 12, 27000),
(111, 'Data Visualization with Python', 'Create charts and dashboards using Matplotlib and Seaborn.', 11, 16000),
(112, 'Database Management with MySQL', 'Design and manage relational databases.', 13, 19000),
(113, 'Ethical Hacking and Pen Testing', 'Learn penetration testing techniques and tools.', 14, 24000),
(114, 'React.js Frontend Development', 'Build fast and responsive UIs with React.', 17, 21000),
(115, 'Natural Language Processing', 'Process and analyze human language with ML.', 15, 26000);

-- Data insertion into lessons
INSERT INTO Lessons (Lesson_id, Course_id, Lesson_title, Content, Duration_minutes) 
VALUES
(31, 101, 'Introduction to Python', 'Overview of Python basics and setup.', 40),
(32, 102, 'Data Types & Variables', 'Understanding different data types.', 50),
(33, 103, 'HTML Basics', 'Structure of HTML documents.', 35),
(34, 104, 'CSS Styling', 'Applying styles with CSS.', 45),
(35, 105, 'SQL Fundamentals', 'Intro to databases and SQL syntax.', 55),
(36, 106, 'Joins & Relationships', 'Working with multiple tables.', 50),
(37, 107, 'Machine Learning Overview', 'Types and applications of ML.', 60),
(38, 108, 'Linear Regression', 'Understanding regression models.', 65),
(39, 109, 'Data Visualization with Matplotlib', 'Creating charts and plots.', 45),
(40, 110, 'Seaborn for Statistics', 'Statistical visualizations with Seaborn.', 50),
(41, 111, 'Web Development Overview', 'Front-end and back-end basics.', 40),
(42, 112, 'JavaScript Basics', 'Intro to JavaScript syntax.', 55),
(43, 113, 'Cybersecurity Basics', 'Introduction to security concepts.', 50),
(44, 114, 'Network Security', 'Protecting data in transit.', 60),
(45, 115, 'Cloud Computing Overview', 'Intro to cloud services and deployment.', 45);

-- Data insertion into Enrollment Table
INSERT INTO Enrollments (Enrollment_id, Student_id, Course_id, Enrollment_date, STATUS) VALUES
(51, 01, 101, '2025-01-05 10:30:00', 'Active'),
(52, 02, 102, '2025-01-10 14:20:00', 'Completed'),
(53, 03, 103, '2025-01-15 09:00:00', 'Dropped'),
(54, 04, 104, '2025-01-20 11:15:00', 'Active'),
(55, 05, 105, '2025-01-25 16:40:00', 'Dropped'),
(56, 06, 106, '2025-01-30 13:25:00', 'Completed'),
(57, 07, 107, '2025-02-02 15:10:00', 'Active'),
(58, 08, 108, '2025-02-05 10:50:00', 'Dropped'),
(59, 01, 109, '2025-02-08 14:30:00', 'Active'),
(60, 10, 110, '2025-02-10 12:15:00', 'Completed'),
(61, 01, 111, '2025-02-12 09:45:00', 'Dropped'),
(62, 02, 112, '2025-02-15 16:20:00', 'Active'),
(63, 09, 113, '2025-02-18 11:35:00', 'Completed'),
(64, 04, 114, '2025-02-20 15:00:00', 'Dropped'),
(65, 05, 115, '2025-02-22 13:10:00', 'Active');

-- insert a data into certificates
INSERT INTO Certifactes (Certificate_id, Student_id, Course_id, Issue_date) 
VALUES
(81, 02, 102, '2025-01-15 10:00:00'),
(82, 06, 106, '2025-02-03 09:30:00'),
(83, 10, 110, '2025-02-14 14:45:00'),
(84, 09, 113, '2025-02-22 11:20:00');

-- show the data 
CREATE VIEW Full_Enrollment_Info AS
SELECT 
    s.Student_id,
    s.First_name AS Student_FirstName,
    s.Last_name AS Student_LastName,
    s.Email AS Student_Email,
    c.Course_id,
    c.Course_name,
    i.First_name AS Instructor_FirstName,
    i.Last_name AS Instructor_LastName,
    e.Enrollment_date,
    e.Status,
    cert.Certificate_id,
    cert.Issue_date
FROM Students s
JOIN Enrollments e ON s.Student_id = e.Student_id
JOIN Courses c ON e.Course_id = c.Course_id
JOIN Instructors i ON c.Instructor_id = i.Instructor_id
LEFT JOIN Certifactes cert ON e.Student_id = cert.Student_id AND e.Course_id = cert.Course_id;


-- DRUD OPERATIONS 

-- 1: CREATE Add new students and instructors into the data 
INSERT INTO Students (Student_id, First_name, Last_name, Email)
VALUES (101, 'Ali', 'Khan', 'ali.khan@example.com');

INSERT INTO Instructors (Instructor_id, First_name , Last_name, Email, Specialization)
VALUES
(150, "Inam", "Ullah", "inam@gmail.com", "AI"); 

-- 2 : Read the complete data 
SELECT * FROM Full_Enrollment_Info;

-- 3: UPDATE Update the data 
UPDATE Students
SET Email = "fawad@gmail.com"
WHERE Student_id = 01;


-- 4: DELETE Delete the data 
DELETE FROM Enrollments
WHERE Enrollment_id = 51
 
-- 2 : Read the complete data 










   

