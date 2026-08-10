-- Reset and create the database
DROP DATABASE IF EXISTS attendance_system;
CREATE DATABASE IF NOT EXISTS attendance_system;
USE attendance_system;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('organizer', 'teacher', 'student') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create teacher table
CREATE TABLE IF NOT EXISTS teacher (
    tid INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    tname VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    clubName VARCHAR(100)
);

-- Create student table
CREATE TABLE IF NOT EXISTS student (
    sid INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    sname VARCHAR(100) NOT NULL,
    class_name VARCHAR(50)
);

-- Create clubs table
CREATE TABLE IF NOT EXISTS clubs (
    clubName VARCHAR(100) PRIMARY KEY,
    confirmationStatus VARCHAR(50)
);

-- Create events table
CREATE TABLE IF NOT EXISTS events (
    eid INT AUTO_INCREMENT PRIMARY KEY,
    ename VARCHAR(100) NOT NULL,
    date DATE NOT NULL,
    startTime TIME NOT NULL,
    endTime TIME NOT NULL,
    image LONGBLOB,
    clubName VARCHAR(100),
    FOREIGN KEY (clubName) REFERENCES clubs(clubName)
);

-- Create class table
CREATE TABLE IF NOT EXISTS class (
    cid INT AUTO_INCREMENT PRIMARY KEY,
    subject VARCHAR(100) NOT NULL,
    sem INT NOT NULL,
    dept VARCHAR(50) NOT NULL,
    tid INT NOT NULL,
    FOREIGN KEY (tid) REFERENCES teacher(tid)
);

-- Create attends table (student-class relationship)
CREATE TABLE IF NOT EXISTS attends (
    cid INT NOT NULL,
    sid INT NOT NULL,
    PRIMARY KEY (cid, sid),
    FOREIGN KEY (cid) REFERENCES class(cid),
    FOREIGN KEY (sid) REFERENCES student(sid)
);

-- Create class_timing table
CREATE TABLE IF NOT EXISTS class_timing (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cid INT NOT NULL,
    day_of_week VARCHAR(10) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    FOREIGN KEY (cid) REFERENCES class(cid)
);

-- Create participatesIn table (student-event relationship)
CREATE TABLE IF NOT EXISTS participatesIn (
    sid INT NOT NULL,
    eid INT NOT NULL,
    PRIMARY KEY (sid, eid),
    FOREIGN KEY (sid) REFERENCES student(sid),
    FOREIGN KEY (eid) REFERENCES events(eid)
);

-- Create registration_details table
CREATE TABLE IF NOT EXISTS registration_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sid INT NOT NULL,
    eid INT NOT NULL,
    usn VARCHAR(20),
    name VARCHAR(100),
    dept VARCHAR(50),
    sem VARCHAR(10),
    FOREIGN KEY (sid) REFERENCES student(sid),
    FOREIGN KEY (eid) REFERENCES events(eid)
);

-- Create teacher_notifications table
CREATE TABLE IF NOT EXISTS teacher_notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tid INT NOT NULL,
    message TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (tid) REFERENCES teacher(tid)
);

-- Insert default admin user
INSERT INTO users (username, password, role) 
VALUES ('admin', 'admin123', 'organizer')
ON DUPLICATE KEY UPDATE username=username;

-- Insert test users for each role
INSERT INTO users (username, password, role) VALUES
('organizer1', 'pass123', 'organizer'),
('teacher1', 'pass123', 'teacher'),
('student1', 'pass123', 'student')
ON DUPLICATE KEY UPDATE username=username;

-- Insert matching teacher and student records
INSERT INTO teacher (username, tname, email, clubName) VALUES ('teacher1', 'Teacher One', 'teacher1@example.com', 'Math Club')
ON DUPLICATE KEY UPDATE username=username;

INSERT INTO student (username, sname, class_name) VALUES ('student1', 'Student One', 'Class A')
ON DUPLICATE KEY UPDATE username=username;
