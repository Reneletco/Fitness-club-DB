SET enable_seqscan = OFF;
EXPLAIN ANALYZE
SELECT * FROM subscription WHERE status = 'активен';