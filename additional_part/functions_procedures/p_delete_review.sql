CREATE OR REPLACE PROCEDURE delete_review(
    p_review_id INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    DELETE FROM review
    WHERE review_id = p_review_id;
END;
$$;