SET enable_seqscan = OFF;
EXPLAIN ANALYZE
SELECT * FROM payment WHERE status = 'оплачен';