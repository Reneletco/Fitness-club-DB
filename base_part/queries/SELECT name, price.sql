SELECT name, price
FROM subscription_type
WHERE price > (SELECT AVG(price) FROM subscription_type);
