SELECT c.full_name, COUNT(v.visit_id) AS visits_count
FROM client c
JOIN visit v ON v.client_id = c.client_id
GROUP BY c.full_name
ORDER BY visits_count DESC;