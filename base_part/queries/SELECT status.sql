SELECT status, COUNT(*) AS subscriptions_count
FROM subscription
GROUP BY status;