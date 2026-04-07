-- Sample Data for Radiology Workflow Manager

-- Disable foreign key checks temporarily to allow resetting data if needed
SET FOREIGN_KEY_CHECKS = 0;

-- Insert Users
INSERT IGNORE INTO users (id, username, password_hash, role, full_name) VALUES 
(1, 'admin', 'admin123', 'ADMIN', 'System Administrator'), 
(2, 'doc1', 'doc123', 'DOCTOR', 'Dr. John Smith'), 
(3, 'nurse1', 'nurse123', 'NURSE', 'Nurse Mary'), 
(4, 'tech1', 'tech123', 'TECHNICIAN', 'Tech Bob'), 
(5, 'rad1', 'rad123', 'RADIOLOGIST', 'Dr. Alice RAY');

-- Insert Patients
INSERT IGNORE INTO patients (id, mrn, full_name, dob, gender, contact_info, status) VALUES 
(1, 'MRN001', 'James Clark', '1985-04-12', 'Male', '555-123-4567', 1),
(2, 'MRN002', 'Sarah Connor', '1990-08-22', 'Female', '555-987-6543', 1),
(3, 'MRN003', 'Robert Bruce', '1970-12-05', 'Male', '555-555-5555', 1),
(4, 'MRN004', 'Emily Davis', '2001-02-14', 'Female', '555-111-2222', 1),
(5, 'MRN005', 'Michael Johnson', '1965-11-30', 'Male', '555-333-4444', 1);

-- Insert Studies
INSERT IGNORE INTO studies (study_id, accession_number, patient_id, doctor_id, modality, body_part, priority, status, time_slot, image_path) VALUES 
(1, 'ACC10001', 1, 2, 'MRI', 'Brain', 'ROUTINE', 'COMPLETED', '2026-03-06 10:00AM', '/images/mri_brain_1.dcm'),
(2, 'ACC10002', 2, 2, 'CT', 'Chest', 'STAT', 'REPORTED', '2026-03-06 11:30AM', '/images/ct_chest_1.dcm'),
(3, 'ACC10003', 3, 2, 'XRAY', 'Knee', 'ROUTINE', 'SCHEDULED', '2026-03-07 09:00AM', NULL),
(4, 'ACC10004', 4, 2, 'ULTRASOUND', 'Abdomen', 'ROUTINE', 'ORDERED', NULL, NULL),
(5, 'ACC10005', 5, 2, 'CT', 'Head', 'STAT', 'COMPLETED', '2026-03-06 01:00PM', '/images/ct_head_1.dcm');

-- Insert Reports
INSERT IGNORE INTO reports (id, study_id, radiologist_id, findings, impression, is_signed) VALUES 
(1, 1, 5, 'Normal brain parenchyma. No acute intracranial hemorrhage, mass effect, or midline shift. Ventricles and sulci are age-appropriate.', 'Unremarkable MRI of the brain.', TRUE),
(2, 2, 5, 'Ground glass opacities in bilateral lower lobes. No pleural effusion. Heart size is normal.', 'Findings consistent with viral pneumonitis.', TRUE),
(3, 5, 5, 'Small acute subdural hematoma along the right cerebral convexity. Mild localized mass effect.', 'Acute right-sided subdural hematoma. Urgent neurosurgical consultation recommended.', FALSE);

-- Insert Treatment Recommendations
INSERT IGNORE INTO treatment_recommendations (id, accession_number, study_id, doctor_id, medication_plan, clinical_decision, follow_up_required) VALUES 
(1, 'ACC10001', 1, 2, 'None currently needed.', 'Discharge with routine follow-up.', FALSE),
(2, 'ACC10002', 2, 2, 'Start broad-spectrum antibiotics and supportive care.', 'Admit to medical floor.', TRUE),
(3, 'ACC10005', 5, 2, 'Manage intracranial pressure, avoid anticoagulants.', 'Admit to ICU and consult neurosurgery.', TRUE);

-- Insert Audit Logs
INSERT IGNORE INTO audit_logs (id, user_id, action) VALUES 
(1, 1, 'Admin logged in'),
(2, 2, 'Doctor ordered MRI for patient 1'),
(3, 4, 'Technician uploaded images for study 1'),
(4, 5, 'Radiologist drafted report for study 1'),
(5, 5, 'Radiologist signed report for study 1'),
(6, 2, 'Doctor ordered STAT CT for patient 2');

-- Insert Notifications
INSERT IGNORE INTO notifications (notification_id, sender_role, receiver_role, patient_id, message, priority, status) VALUES 
(1, 'DOCTOR', 'TECHNICIAN', 1, 'New MRI Brain ordered', 'ROUTINE', 1),
(2, 'DOCTOR', 'TECHNICIAN', 2, 'STAT CT Chest ordered - Urgent', 'STAT', 1),
(3, 'RADIOLOGIST', 'DOCTOR', 1, 'Report completed for MRI Brain', 'ROUTINE', 0),
(4, 'RADIOLOGIST', 'DOCTOR', 2, 'STAT Report completed for CT Chest', 'STAT', 0),
(5, 'DOCTOR', 'TECHNICIAN', 5, 'STAT CT Head ordered - Urgent', 'STAT', 0);

-- Insert DICOM Files
INSERT IGNORE INTO dicom_files (id, study_id, file_path, uploaded_by) VALUES 
(1, 1, '/images/mri_brain_1.dcm', 4),
(2, 2, '/images/ct_chest_1.dcm', 4),
(3, 5, '/images/ct_head_1.dcm', 4);

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;
