
CREATE DATABASE civic_complaint_portal;

USE civic_complaint_portal;

-- 1. Officer Table
CREATE TABLE Officer (
    officer_id INT PRIMARY KEY AUTO_INCREMENT,
    officer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    designation VARCHAR(50) NOT NULL
);

-- 2. Ward Table
CREATE TABLE Ward (
    ward_id INT PRIMARY KEY AUTO_INCREMENT,
    ward_name VARCHAR(100) NOT NULL,
    area_name VARCHAR(100) NOT NULL,
    officer_id INT NOT NULL,
    FOREIGN KEY (officer_id)
        REFERENCES Officer(officer_id)
);

-- 3. Citizen Table
CREATE TABLE Citizen (
    citizen_id INT PRIMARY KEY AUTO_INCREMENT,
    citizen_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE
);

-- 4. Complaint Table
CREATE TABLE Complaint (
    complaint_id INT PRIMARY KEY AUTO_INCREMENT,
    citizen_id INT NOT NULL,
    ward_id INT NOT NULL,
    complaint_type ENUM('Water', 'Road') NOT NULL,
    description TEXT NOT NULL,
    complaint_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Pending', 'In Progress', 'Resolved')
        NOT NULL DEFAULT 'Pending',
    resolved_date DATETIME NULL,

    FOREIGN KEY (citizen_id)
        REFERENCES Citizen(citizen_id),

    FOREIGN KEY (ward_id)
        REFERENCES Ward(ward_id),

    CHECK (
        resolved_date IS NULL OR
        resolved_date >= complaint_date
    ),

    CHECK (
        (status = 'Resolved' AND resolved_date IS NOT NULL)
        OR
        (status <> 'Resolved' AND resolved_date IS NULL)
    )
);

-- 5. Escalation Log Table
CREATE TABLE Escalation_Log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    complaint_id INT NOT NULL,
    old_officer_id INT NOT NULL,
    new_officer_id INT NOT NULL,
    escalation_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    reason VARCHAR(255) NOT NULL,

    FOREIGN KEY (complaint_id)
        REFERENCES Complaint(complaint_id),

    FOREIGN KEY (old_officer_id)
        REFERENCES Officer(officer_id),

    FOREIGN KEY (new_officer_id)
        REFERENCES Officer(officer_id),

    CHECK (old_officer_id <> new_officer_id)
);
