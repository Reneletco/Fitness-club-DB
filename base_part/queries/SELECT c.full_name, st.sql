SELECT c.full_name, st.name AS subscription_name, s.end_date
FROM subscription s
JOIN client c ON c.client_id = s.client_id
JOIN subscription_type st ON st.subscription_type_id = s.subscription_type_id
WHERE s.status = 'активен'
ORDER BY s.end_date;