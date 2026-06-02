-- Job Portal Database Schema
-- Execute this script in MySQL to create the required database and tables

-- Create database
CREATE DATABASE IF NOT EXISTS jobportal;
USE jobportal;

-- Table: users
CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: jobs
CREATE TABLE IF NOT EXISTS jobs (
    job_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    company VARCHAR(100),
    location VARCHAR(100),
    posted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: applications
CREATE TABLE IF NOT EXISTS applications (
    app_id INT AUTO_INCREMENT PRIMARY KEY,
    job_id INT NOT NULL,
    applicant_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    resume TEXT,
    applied_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES jobs(job_id) ON DELETE CASCADE
);

-- Insert sample data for testing (optional)
INSERT INTO jobs (title, description, company, location) VALUES
('Software Engineer', 'Develop and maintain web applications using Java and Spring Boot', 'Tech Corp', 'Bangalore'),
('Data Analyst', 'Analyze business data and create reports', 'Data Solutions Inc', 'Mumbai'),
('Frontend Developer', 'Build responsive user interfaces with React', 'WebDev Studio', 'Pune');

-- Display tables
SHOW TABLES;

-- Display structure of each table
DESCRIBE users;
DESCRIBE jobs;
DESCRIBE applications;
