-- расписание тренировок с клубом, залом, тренером и подсчетом мест (обычное представление)
CREATE OR REPLACE VIEW v_training_schedule AS
SELECT t.training_id,
    t.start_datetime,
    t.end_datetime,
    h.name AS hall_name,
    c.name AS club_name,
    tt.name AS t_training_type,
    tr.full_name,
    t.max_participants,
    COUNT(tb.client_id) AS booked_count,
    t.max_participants - COUNT(tb.client_id) AS Free_places
FROM training t
JOIN hall h ON t.hall_id = h.hall_id
JOIN club c ON h.club_id = c.club_id
JOIN trainer tr ON t.trainer_id = tr.trainer_id
JOIN training_type tt ON t.training_type_id = tt.training_type_id
LEFT JOIN training_booking tb ON tb.training_id = t.training_id AND tb.status != 'отменён'
GROUP BY t.training_id, t.start_datetime, t.end_datetime, h.name, c.name, tt.name, tr.full_name, t.max_participants;
SELECT * FROM v_training_schedule;