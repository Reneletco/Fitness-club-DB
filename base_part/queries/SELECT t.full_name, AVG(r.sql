SELECT t.full_name, AVG(r.rating) AS avg_rating, COUNT(*) AS reviews_count
FROM review r
JOIN trainer t ON t.trainer_id = r.trainer_id
GROUP BY t.full_name
ORDER BY avg_rating DESC;