-- Database Schema for Radiology Workflow Manager

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mrn VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR(10) NOT NULL,
    contact_info VARCHAR(255),
    status INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS studies (
    study_id INT AUTO_INCREMENT PRIMARY KEY,
    accession_number VARCHAR(20) UNIQUE NOT NULL,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    modality VARCHAR(20) NOT NULL,
    body_part VARCHAR(50) NOT NULL,
    priority VARCHAR(10) NOT NULL,
    status VARCHAR(20) NOT NULL,
    study_date_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    time_slot VARCHAR(50),
    image_path VARCHAR(255),
    study_request_time TIMESTAMP NULL,
    scan_upload_time TIMESTAMP NULL,
    report_completion_time TIMESTAMP NULL,
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (doctor_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS reports (
    id INT AUTO_INCREMENT PRIMARY KEY,
    study_id INT UNIQUE NOT NULL,
    radiologist_id INT NOT NULL,
    findings TEXT,
    impression TEXT,
    signed_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_signed BOOLEAN DEFAULT FALSE,
    archived_record LONGBLOB,
    FOREIGN KEY (study_id) REFERENCES studies(study_id),
    FOREIGN KEY (radiologist_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS treatment_recommendations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    accession_number VARCHAR(20) NOT NULL,
    study_id INT UNIQUE NOT NULL,
    doctor_id INT NOT NULL,
    medication_plan TEXT NOT NULL,
    clinical_decision TEXT NOT NULL,
    follow_up_required BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (study_id) REFERENCES studies(study_id),
    FOREIGN KEY (doctor_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS audit_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action VARCHAR(255) NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS notifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_role VARCHAR(20) NOT NULL,
    receiver_role VARCHAR(20) NOT NULL,
    patient_id INT NOT NULL,
    message TEXT NOT NULL,
    priority VARCHAR(10) NOT NULL,
    status INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);

CREATE TABLE IF NOT EXISTS dicom_files (
    id INT AUTO_INCREMENT PRIMARY KEY,
    study_id INT NOT NULL,
    file_path VARCHAR(255) NOT NULL,
    uploaded_by INT NOT NULL,
    upload_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (study_id) REFERENCES studies(study_id),
    FOREIGN KEY (uploaded_by) REFERENCES users(id)
);
