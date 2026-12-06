SELECT e.name, e.category, he.quantity
FROM hall_equipment he
JOIN equipment e ON e.equipment_id = he.equipment_id
WHERE he.hall_id = 1
ORDER BY e.name;