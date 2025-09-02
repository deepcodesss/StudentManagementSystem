-- Create database
CREATE DATABASE IF NOT EXISTS studentdb CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE studentdb;

-- Create a dedicated user (recommended; or keep using root if you prefer)
CREATE USER IF NOT EXISTS 'student_user'@'localhost' IDENTIFIED BY 'user';
GRANT ALL PRIVILEGES ON studentdb.* TO 'student_user'@'localhost';
FLUSH PRIVILEGES;

-- Create table (student_id unique via PRIMARY KEY)
CREATE TABLE IF NOT EXISTS students (
  student_id      INT PRIMARY KEY,
  student_name    VARCHAR(100)    NOT NULL,
  student_grade   DECIMAL(5,2)    NOT NULL,
  dob             DATE            NOT NULL,
  gender          ENUM('Male','Female') NOT NULL,
  contact         VARCHAR(15)     NOT NULL,
  email           VARCHAR(120)    NOT NULL,
  created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_email (email)
);
