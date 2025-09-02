# Student Management System

A simple Java Swing desktop application for managing student information. It allows you to add, delete, and search for student records using a MySQL database.

## Features

- Add student records (name, ID, grade, date of birth, gender, contact, email)
- Reset form fields
- Delete student records
- Search for a student by ID
- Connects to MySQL for persistent storage

## Prerequisites

- Java Development Kit (JDK)
- MySQL Server
- MySQL Connector/J (JDBC driver)
- MySQL database named `studentdb`
- MySQL user (default in code: `root` / `Password`, or use your own)

## MySQL Setup

Open your MySQL client and run:

```sql
-- Create database and user
CREATE DATABASE IF NOT EXISTS studentdb CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE studentdb;
CREATE USER IF NOT EXISTS 'student_user'@'localhost' IDENTIFIED BY 'user';
GRANT ALL PRIVILEGES ON studentdb.* TO 'student_user'@'localhost';
FLUSH PRIVILEGES;

-- Create students table
CREATE TABLE students (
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
```

## Folder Structure

- `src/` - Java source files
- `lib/` - Dependencies (JDBC driver, etc.)
- `sql/` - SQL schema and setup scripts

## Installation

1. Clone the repository:
    ```sh
    git clone https://github.com/deepcodess/StudentManagementSystem.git
    ```
2. Open the project in your Java IDE (VS Code, IntelliJ, Eclipse).
3. Ensure MySQL Connector/J is in your classpath (`lib/` folder).
4. Update database credentials in `StudentManagementSystem.java` if needed:
    ```java
    private static final String DB_URL = "jdbc:mysql://localhost:3306/studentdb";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Password"; // Change as needed
    ```
5. Build and run the application.

## Usage

- Launch the application.
- Enter student details and click "Add Student".
- Use "Reset" to clear fields.
- Select a row and click "Delete Record" to remove a student.
- Search by ID using the search field.

## Running from Terminal

Compile and run (assuming JDBC jar in `lib/`):

```sh
javac -cp "lib/*" -d bin src/StudentManagementSystem.java
java -cp "bin;lib/*" StudentManagementSystem
```


##  Developer 
  
 - Rajdeep Mishra 

## Collaborator
 
 - Rajeev Singh.
   https://github.com/rajeevsingh3108


## Contributing

Feel free to contribute via pull requests or report issues.
  
---
