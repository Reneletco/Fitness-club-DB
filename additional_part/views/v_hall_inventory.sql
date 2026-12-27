-- список оборудования и его количества по клубам и залам (обычное представление)
CREATE OR REPLACE VIEW v_hall_inventory AS
SELECT he.equipment_id,
    e.name AS equipment_name,
    c.name AS club_name,
    h.name AS hall_name,
    he.quantity
FROM hall_equipment he
JOIN hall h ON h.hall_id = he.hall_id
JOIN equipment e ON e.equipment_id = he.equipment_id
JOIN club c ON c.club_id = h.club_id;
SELECT * FROM v_hall_inventory;
