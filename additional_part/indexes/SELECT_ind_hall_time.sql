SET enable_seqscan = OFF;
EXPLAIN ANALYZE
SELECT * FROM training
WHERE hall_id = 34
AND start_datetime >= '2026-10-10 00:00:00';
