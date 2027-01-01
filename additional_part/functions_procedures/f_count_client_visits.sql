CREATE OR REPLACE FUNCTION count_client_visits(
    f_client_id INTEGER
)
RETURNS INTEGER
STABLE
LANGUAGE sql
AS $$
    SELECT COUNT(*)
    FROM visit
    WHERE client_id = f_client_id 
$$;
