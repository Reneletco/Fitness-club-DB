SELECT tt.name AS training_name, tr.full_name AS trainer,
       h.name AS hall, t.start_datetime
FROM training t
JOIN training_type tt ON tt.training_type_id = t.training_type_id
JOIN trainer tr ON tr.trainer_id = t.trainer_id
JOIN hall h ON h.hall_id = t.hall_id
WHERE t.start_datetime BETWEEN '2026-12-07 00:00:00' AND '2026-12-09 23:59:59'
ORDER BY t.start_datetime;