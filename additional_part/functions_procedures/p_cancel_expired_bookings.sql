CREATE OR REPLACE PROCEDURE cancel_expired_bookings()
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE training_booking tb
    SET valid = FALSE
    FROM training t
    WHERE tb.training_id = t.training_id
        AND t.end_datetime < CURRENT_TIMESTAMP
        AND tb.valid = TRUE;
END;
$$;
