SELECT t.training_id, tt.name AS training_name, COUNT(*) AS booked
FROM training_booking b
JOIN training t ON t.training_id = b.training_id
JOIN training_type tt ON tt.training_type_id = t.training_type_id
WHERE b.status <> 'отменён'
GROUP BY t.training_id, tt.name
HAVING COUNT(*) >= 2;