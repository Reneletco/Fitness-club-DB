SELECT t.full_name, t.specialization, cl.name AS club_name
FROM trainer t
JOIN club cl ON cl.club_id = t.club_id;