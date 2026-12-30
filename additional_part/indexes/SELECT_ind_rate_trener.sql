SET enable_seqscan = OFF;
EXPLAIN ANALYZE
SELECT * FROM review WHERE trainer_id = 83 AND rating = 5;