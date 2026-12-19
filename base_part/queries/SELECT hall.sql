SELECT h.name AS hall_name, h.capacity, cl.name AS club_name
FROM hall h
JOIN club cl ON cl.club_id = h.club_id
WHERE h.capacity > 20
ORDER BY h.capacity DESC;