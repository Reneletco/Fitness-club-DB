-- сводная статистика по тренерам: ФИО, специализация, клуб, кол-во его тренировок, кол-во отзывов (материальное представление)
DROP MATERIALIZED VIEW IF EXISTS mv_trainer_rating_stats;
CREATE MATERIALIZED VIEW mv_trainer_rating_stats AS
SELECT t.trainer_id,
    t.full_name,
    t.specialization,
    t.phone,
    c.name AS Club_name,
    COUNT(DISTINCT tr.training_id) AS Training_count,
    COUNT(DISTINCT r.review_id) AS Review_count,
    ROUND(AVG(r.rating), 1) AS Average_rating
FROM trainer t
JOIN club c ON c.club_id = t.club_id
LEFT JOIN review r ON r.trainer_id = t.trainer_id
LEFT JOIN training tr ON tr.trainer_id = t.trainer_id
GROUP BY t.trainer_id, t.full_name, t.specialization, t.phone, c.name;
SELECT * FROM mv_trainer_rating_stats;