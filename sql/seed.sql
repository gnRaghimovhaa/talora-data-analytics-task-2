
--schema cedveli
CREATE TABLE applications (
    application_id INTEGER PRIMARY KEY,
    created_at DATE,
    score INTEGER,
    status TEXT
);

SELECT * FROM applications;


--1den 100e qeder reqemler yaradan cedvelin yaradilmasi
WITH RECURSIVE numbers(id) AS (
    SELECT 1
    UNION ALL
    SELECT id +1
    FROM numbers
    WHERE id<100
)
INSERT INTO applications (application_id, created_at, status, score)
SELECT
    id,
    DATE('2026-11-01','+' || id || 'days'),
    CASE
        WHEN id%3=0 THEN 'approved'
        WHEN id%3=1 THEN 'rejected'
        ELSE 'pending'
    END,
    id%100
FROM numbers;

