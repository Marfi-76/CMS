-- Course Management System Database Schema
-- Execute this script in MySQL to set up the database

-- Create database
CREATE DATABASE IF NOT EXISTS course_management_db;
USE course_management_db;

-- Table: users
-- Stores all user information including admins, teachers, and students
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    user_type ENUM('admin', 'teacher', 'student') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: courses
-- Stores course information and teacher assignments
CREATE TABLE IF NOT EXISTS courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    teacher_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Table: registrations
-- Stores student course registrations
CREATE TABLE IF NOT EXISTS registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    UNIQUE KEY unique_registration (student_id, course_id)
);

-- Insert sample admin user
-- Username: admin, Password: admin123
INSERT INTO users (name, email, username, password, user_type) 
VALUES ('Admin User', 'admin@coursemanagement.com', 'admin', 'admin123', 'admin');

-- Insert sample teacher users
INSERT INTO users (name, email, username, password, user_type) 
VALUES 
('Dr. John Smith', 'john.smith@university.com', 'john.smith', 'teacher123', 'teacher'),
('Dr. Sarah Johnson', 'sarah.johnson@university.com', 'sarah.johnson', 'teacher123', 'teacher'),
('Prof. Michael Brown', 'michael.brown@university.com', 'michael.brown', 'teacher123', 'teacher');

-- Insert sample student users
INSERT INTO users (name, email, username, password, user_type) 
VALUES 
('Alice Cooper', 'alice.cooper@student.com', 'alice.cooper', 'student123', 'student'),
('Bob Wilson', 'bob.wilson@student.com', 'bob.wilson', 'student123', 'student'),
('Carol Davis', 'carol.davis@student.com', 'carol.davis', 'student123', 'student');

-- Insert sample courses
INSERT INTO courses (course_name, course_code, description, teacher_id) 
VALUES 
('Introduction to Programming', 'CS101', 'Learn the fundamentals of programming using Java', 2),
('Data Structures and Algorithms', 'CS201', 'Advanced data structures and algorithm design', 3),
('Web Development', 'CS301', 'Build modern web applications with HTML, CSS, JavaScript, and frameworks', 4),
('Database Management Systems', 'CS202', 'Relational databases, SQL, and database design principles', 2);

-- Insert sample registrations
INSERT INTO registrations (student_id, course_id) 
VALUES 
(5, 1), -- Alice registered for CS101
(5, 3), -- Alice registered for CS301
(6, 1), -- Bob registered for CS101
(6, 2), -- Bob registered for CS201
(7, 3), -- Carol registered for CS301
(7, 4); -- Carol registered for CS202

-- Display verification message
SELECT 'Database setup completed successfully!' as Status;
SELECT CONCAT('Total Users: ', COUNT(*)) as Info FROM users;
SELECT CONCAT('Total Courses: ', COUNT(*)) as Info FROM courses;
SELECT CONCAT('Total Registrations: ', COUNT(*)) as Info FROM registrations;
