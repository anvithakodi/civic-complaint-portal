
USE civic_complaint_portal;

-- 1. Display all citizens
SELECT * FROM Citizen;

-- 2. Display all complaints with citizen details
SELECT
    c.complaint_id,
    ci.citizen_name,
    c.complaint_type,
    c.description,
    c.status
FROM Complaint c
JOIN Citizen ci
    ON c.citizen_id = ci.citizen_id;

-- 3. Display wards with their assigned officers
SELECT
    w.ward_name,
    w.area_name,
    o.officer_name,
    o.designation
FROM Ward w
JOIN Officer o
    ON w.officer_id = o.officer_id;

-- 4. Average resolution days per ward
SELECT
    w.ward_name,
    o.officer_name,
    ROUND(AVG(DATEDIFF(c.resolved_date, c.complaint_date)), 2)
        AS average_resolution_days
FROM Complaint c
JOIN Ward w
    ON c.ward_id = w.ward_id
JOIN Officer o
    ON w.officer_id = o.officer_id
WHERE c.status = 'Resolved'
GROUP BY w.ward_id, w.ward_name, o.officer_name;

-- 5. Count complaints by type
SELECT
    complaint_type,
    COUNT(*) AS total_complaints
FROM Complaint
GROUP BY complaint_type;

-- 6. Display wards having more than one complaint
SELECT
    w.ward_name,
    COUNT(c.complaint_id) AS total_complaints
FROM Ward w
JOIN Complaint c
    ON w.ward_id = c.ward_id
GROUP BY w.ward_id, w.ward_name
HAVING COUNT(c.complaint_id) > 1;

-- 7. Find citizens who have submitted complaints
SELECT citizen_name
FROM Citizen
WHERE citizen_id IN (
    SELECT citizen_id
    FROM Complaint
);

-- 8. Display all pending complaints
SELECT
    complaint_id,
    complaint_type,
    description,
    complaint_date
FROM Complaint
WHERE status = 'Pending'
ORDER BY complaint_date DESC;

-- 9. Display complaint escalation history
SELECT
    e.log_id,
    c.complaint_id,
    old_o.officer_name AS previous_officer,
    new_o.officer_name AS new_officer,
    e.escalation_date,
    e.reason
FROM Escalation_Log e
JOIN Complaint c
    ON e.complaint_id = c.complaint_id
JOIN Officer old_o
    ON e.old_officer_id = old_o.officer_id
JOIN Officer new_o
    ON e.new_officer_id = new_o.officer_id;

-- 10. Create a view for complaint details
CREATE VIEW Complaint_Details AS
SELECT
    c.complaint_id,
    ci.citizen_name,
    w.ward_name,
    o.officer_name,
    c.complaint_type,
    c.description,
    c.status,
    c.complaint_date,
    c.resolved_date
FROM Complaint c
JOIN Citizen ci
    ON c.citizen_id = ci.citizen_id
JOIN Ward w
    ON c.ward_id = w.ward_id
JOIN Officer o
    ON w.officer_id = o.officer_id;

-- Display the view
SELECT * FROM Complaint_Details;
