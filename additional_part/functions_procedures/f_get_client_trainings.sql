CREATE OR REPLACE FUNCTION get_client_trainings(
    f_client_id INTEGER
)
RETURNS TABLE(
    training_id INTEGER,
    training_name VARCHAR(100),
    trainer_name VARCHAR(100),
    start_datetime TIMESTAMP,
    booking_status VARCHAR(20)
)
STABLE
LANGUAGE sql
AS $$
    SELECT
        t.training_id,
        type.name,
        trainer.full_name,
        t.start_datetime,
        tb.status
    FROM training_booking tb
    JOIN training t
        ON tb.training_id = t.training_id
    JOIN training_type type
        ON t.training_type_id = type.training_type_id
    JOIN trainer
        ON t.trainer_id = trainer.trainer_id
    WHERE tb.client_id = f_client_id
    ORDER BY t.start_datetime;
$$;