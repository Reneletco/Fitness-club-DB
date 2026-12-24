SELECT cl.name AS club_name, SUM(p.amount) AS total_paid
FROM payment p
JOIN subscription s ON s.subscription_id = p.subscription_id
JOIN club cl ON cl.club_id = s.club_id
WHERE p.status = 'оплачен'
GROUP BY cl.name;