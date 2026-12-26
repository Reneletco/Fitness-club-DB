SET enable_seqscan = OFF;
EXPLAIN ANALYZE
SELECT * FROM client WHERE phone = '+7 999 835-88-73';