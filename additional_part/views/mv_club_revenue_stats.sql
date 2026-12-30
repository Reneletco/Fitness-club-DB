-- финансовая статистика по клубам: число абонементов, оплат, общая выручка SUM, средний платёж AVG (материальное представление)
DROP MATERIALIZED VIEW IF EXISTS mv_club_revenue_stats;
CREATE MATERIALIZED VIEW mv_club_revenue_stats AS
SELECT c.club_id,
    c.name AS club_name,
    COUNT(DISTINCT s.subscription_id) AS Sub_count,
    SUM(p.amount) AS Amount,
    ROUND(AVG(p.amount), 2) AS Average_payment
FROM club c
JOIN subscription s ON s.club_id = c.club_id
JOIN payment p ON p.subscription_id = s.subscription_id WHERE p.status = 'оплачен'
GROUP BY c.club_id, c.name;
SELECT * FROM mv_club_revenue_stats;
