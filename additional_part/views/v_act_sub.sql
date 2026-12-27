-- действующие абонементы клиентов (обычное представление)
CREATE OR REPLACE VIEW v_act_sub AS
SELECT s.subscription_id,
    c.full_name,
    c.phone,
    cb.name AS club_name,
    st.name AS subscription_name,
    st.visits_limit,
    s.start_date,
    s.end_date
FROM subscription s 
JOIN client c ON s.client_id = c.client_id
JOIN club cb ON s.club_id = cb.club_id
JOIN subscription_type st ON s.subscription_type_id = st.subscription_type_id
WHERE s.status = 'активен';
SELECT * FROM v_act_sub;