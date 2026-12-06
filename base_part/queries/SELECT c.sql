SELECT c.full_name
FROM client c
LEFT JOIN visit v ON v.client_id = c.client_id
WHERE v.visit_id IS NULL;