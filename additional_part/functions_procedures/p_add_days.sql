CREATE OR REPLACE PROCEDURE add_subscription_days(
    p_client_id INTEGER,
    p_days INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE subscription
    SET end_date = end_date + p_days
    WHERE client_id = p_client_id;
END;
$$