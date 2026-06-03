-- Application count by status
SELECT status, COUNT(*) AS application_count
FROM applications
GROUP BY status
ORDER BY application_count DESC;

-- Applications by sector
SELECT c.sector, COUNT(*) AS total_applications
FROM applications a
JOIN companies c ON a.company_id = c.company_id
GROUP BY c.sector;

-- Most effective source channels
SELECT source_channel, COUNT(*) AS applications
FROM applications
GROUP BY source_channel
ORDER BY applications DESC;

-- Accepted or interview applications
SELECT c.company_name, a.position_title, a.status
FROM applications a
JOIN companies c ON a.company_id = c.company_id
WHERE a.status IN ('Accepted', 'Interview');

-- Monthly application trend
SELECT strftime('%Y-%m', application_date) AS month, COUNT(*) AS total
FROM applications
GROUP BY month
ORDER BY month;
