CREATE DATABASE IF NOT EXISTS careerconnect_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE careerconnect_db;
CREATE TABLE IF NOT EXISTS users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 full_name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 role ENUM('student','recruiter') NOT NULL DEFAULT 'student',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS jobs (
 id INT AUTO_INCREMENT PRIMARY KEY,
 recruiter_id INT NOT NULL,
 title VARCHAR(150) NOT NULL,
 company VARCHAR(150) NOT NULL,
 location VARCHAR(120) NOT NULL,
 job_type ENUM('Internship','Full-time','Part-time','Remote') NOT NULL DEFAULT 'Internship',
 salary VARCHAR(100) DEFAULT '',
 skills VARCHAR(255) DEFAULT '',
 description TEXT NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (recruiter_id) REFERENCES users(id) ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS applications (
 id INT AUTO_INCREMENT PRIMARY KEY,
 job_id INT NOT NULL,
 student_id INT NOT NULL,
 resume_file VARCHAR(255) NOT NULL,
 cover_note TEXT,
 status ENUM('Applied','Under Review','Shortlisted','Rejected') NOT NULL DEFAULT 'Applied',
 applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 UNIQUE KEY unique_application (job_id, student_id),
 FOREIGN KEY (job_id) REFERENCES jobs(id) ON DELETE CASCADE,
 FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE
);
