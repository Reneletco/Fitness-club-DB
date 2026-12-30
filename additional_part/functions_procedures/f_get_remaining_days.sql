CREATE OR REPLACE FUNCTION get_remaining_subscription_days(
    f_client_id INTEGER
)
RETURNS INTEGER
STABLE
LANGUAGE sql
AS $$
    SELECT
        end_date - CURRENT_DATE
    FROM subscription
    WHERE client_id = f_client_id;
$$;