SET enable_seqscan = OFF;
EXPLAIN ANALYZE
SELECT COUNT(*) FROM visit WHERE subscription_id = 12;