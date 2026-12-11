
USE civic_complaint_portal;

-- 1. Insert Officers
INSERT INTO Officer (officer_name, phone, designation) VALUES
('Ravi Kumar', '9876500001', 'Ward Officer'),
('Priya Sharma', '9876500002', 'Senior Officer'),
('Amit Verma', '9876500003', 'Water Department Officer'),
('Sneha Rao', '9876500004', 'Road Department Officer'),
('Kiran Patel', '9876500005', 'Ward Officer'),
('Meena Das', '9876500006', 'Senior Officer'),
('Arjun Singh', '9876500007', 'Water Department Officer'),
('Divya Nair', '9876500008', 'Road Department Officer'),
('Rahul Jain', '9876500009', 'Ward Officer'),
('Pooja Reddy', '9876500010', 'Senior Officer');

-- 2. Insert Wards
INSERT INTO Ward (ward_name, area_name, officer_id) VALUES
('Ward 1', 'Shankar Nagar', 1),
('Ward 2', 'Civil Lines', 2),
('Ward 3', 'Telibandha', 3),
('Ward 4', 'Pandri', 4),
('Ward 5', 'Mowa', 5),
('Ward 6', 'Amanaka', 6),
('Ward 7', 'Devendra Nagar', 7),
('Ward 8', 'Katora Talab', 8),
('Ward 9', 'Samta Colony', 9),
('Ward 10', 'Avanti Vihar', 10);

-- 3. Insert Citizens
INSERT INTO Citizen (citizen_name, phone, email) VALUES
('Ananya Sharma', '9123400001', 'ananya@gmail.com'),
('Rahul Mehta', '9123400002', 'rahul@gmail.com'),
('Sneha Gupta', '9123400003', 'sneha@gmail.com'),
('Vikram Rao', '9123400004', 'vikram@gmail.com'),
('Neha Verma', '9123400005', 'neha@gmail.com'),
('Aarav Patel', '9123400006', 'aarav@gmail.com'),
('Isha Singh', '9123400007', 'isha@gmail.com'),
('Rohan Das', '9123400008', 'rohan@gmail.com'),
('Meera Nair', '9123400009', 'meera@gmail.com'),
('Kabir Jain', '9123400010', 'kabir@gmail.com');

-- 4. Insert Complaints
INSERT INTO Complaint
(citizen_id, ward_id, complaint_type, description,
 complaint_date, status, resolved_date)
VALUES
(1, 1, 'Water', 'Water pipeline leakage',
 '2026-11-01 09:00:00', 'Resolved', '2026-11-03 10:00:00'),

(2, 2, 'Road', 'Large pothole on main road',
 '2026-11-02 10:00:00', 'Resolved', '2026-11-06 12:00:00'),

(3, 3, 'Water', 'Irregular water supply',
 '2026-11-03 11:00:00', 'In Progress', NULL),

(4, 4, 'Road', 'Damaged road surface',
 '2026-11-04 08:30:00', 'Resolved', '2026-11-09 09:00:00'),

(5, 5, 'Water', 'Dirty drinking water',
 '2026-11-05 12:00:00', 'Pending', NULL),

(6, 6, 'Road', 'Broken footpath',
 '2026-11-06 14:00:00', 'Resolved', '2026-11-08 15:00:00'),

(7, 7, 'Water', 'Low water pressure',
 '2026-11-07 09:30:00', 'In Progress', NULL),

(8, 8, 'Road', 'Street road damage',
 '2026-11-08 10:30:00', 'Pending', NULL),

(9, 9, 'Water', 'Water leakage near house',
 '2026-11-09 11:30:00', 'Resolved', '2026-11-12 13:00:00'),

(10, 10, 'Road', 'Potholes causing traffic problems',
 '2026-11-10 16:00:00', 'Pending', NULL);

-- 5. Insert Escalation Logs
INSERT INTO Escalation_Log
(complaint_id, old_officer_id, new_officer_id,
 escalation_date, reason)
VALUES
(1, 1, 2, '2026-11-02 10:00:00', 'Delayed resolution'),
(2, 2, 3, '2026-11-03 11:00:00', 'Urgent road repair'),
(3, 3, 4, '2026-11-04 12:00:00', 'Repeated complaint'),
(4, 4, 5, '2026-11-05 09:00:00', 'Work not completed'),
(5, 5, 6, '2026-11-06 10:00:00', 'Citizen escalation'),
(6, 6, 7, '2026-11-07 11:00:00', 'Additional inspection required'),
(7, 7, 8, '2026-11-08 12:00:00', 'Delayed action'),
(8, 8, 9, '2026-11-09 13:00:00', 'Repeated road issue'),
(9, 9, 10, '2026-11-10 14:00:00', 'Higher authority review'),
(10, 10, 1, '2026-11-11 15:00:00', 'Pending for too long');
