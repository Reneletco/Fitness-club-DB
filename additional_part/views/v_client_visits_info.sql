-- журнал посещений с ФИО клиента, клубом, залом и типом абонемента (обычное представление)
CREATE OR REPLACE VIEW v_client_visits_info AS
SELECT v.visit_id,
    v.visit_datetime,
    c.full_name,
    cb.name AS club_name,
    h.name AS hall_name,
    st.name AS sub_type_name
FROM visit v
JOIN client c ON c.client_id = v.client_id
JOIN hall h ON h.hall_id = v.hall_id
JOIN subscription s ON s.subscription_id = v.subscription_id
JOIN subscription_type st ON st.subscription_type_id = s.subscription_type_id
JOIN club cb ON cb.club_id = s.club_id;
SELECT * FROM v_client_visits_info;
