
USE civic_complaint_portal;

-- TRANSACTION 1: Successful complaint escalation

START TRANSACTION;

-- Change the assigned officer of Ward 1
UPDATE Ward
SET officer_id = 2
WHERE ward_id = 1;

-- Record the escalation
INSERT INTO Escalation_Log
(complaint_id, old_officer_id, new_officer_id, reason)
VALUES
(1, 1, 2, 'Complaint escalated due to delayed resolution');

COMMIT;

-- Verify successful escalation
SELECT * FROM Ward WHERE ward_id = 1;

SELECT * FROM Escalation_Log
WHERE complaint_id = 1;


-- TRANSACTION 2: Demonstrate ROLLBACK

START TRANSACTION;

-- Temporarily change assigned officer
UPDATE Ward
SET officer_id = 3
WHERE ward_id = 1;

-- Temporarily insert escalation record
INSERT INTO Escalation_Log
(complaint_id, old_officer_id, new_officer_id, reason)
VALUES
(1, 2, 3, 'Test escalation for rollback demonstration');

-- Cancel both changes
ROLLBACK;

-- Verify that the previous committed data remains unchanged
SELECT * FROM Ward WHERE ward_id = 1;

SELECT * FROM Escalation_Log
WHERE complaint_id = 1;
