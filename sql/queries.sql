
--KPI hesablamalari 
--1. statuslara gore muraciet sayi
SELECt status, COUNT(*) AS applcation_count
FROM applications
GROUP BY status;


-- 1.1.muracietlerden qebul olanlarin faizinin hesablanmasi
-- qebul faizini tapmaq ucun qebul alanlarin muraciet sayini 100 vurub umumi muraciet sayina bolluruk
SELECT 
COUNT(*) AS total_applications,
COUNT(CASE WHEN status='approved' THEN 1 END) AS approved_count,
COUNT(CASE WHEN status='approved' THEN 1 END) * 100 / COUNT(*) AS approval_rate
FROM applications;



-- 2.status bolgusu- her bir status novunun faiz bolgusu
SELECT status,
COUNT(*) AS count,
COUNT(*) * 100.0 / (SELECT COUNT(*) FROM applications) AS status_rate
FROM applications
GROUP BY status;


--3. orta bal hesablanmasi
SELECT AVG(score) AS average_score
FROM applications;


--4. reddlerin faizi
SELECT 
COUNT(*) AS total_applications,
SUM(status='rejected') AS rejected_count,
SUM(status='rejected') * 100 / COUNT(*) AS rejected_rate
FROM applications;


-- 5.maksimal bal hesablanmasi
SELECT MAX(score) AS highest_score
FROM applications;




--TEST1. approved ile total nisbetinin hesablanmasi
SELECT
COUNT(CASE WHEN status = 'Approved' THEN 1 END) * 1.0 / COUNT(*) AS approval_rate
FROM applications_ratio;


--TEST2. bos cedvel 0 muracieti
--bos cedvelin yaradilmasi
CREATE TABLE empty_applications (
    application_id INTEGER PRIMARY KEY,
    status TEXT
);
--0-a bolunmenin yoxlanmasi
SELECT
COUNT(CASE WHEN status = 'Approved' THEN 1 END) * 1.0 /
NULLIF(COUNT(*),0) AS approval_rate
FROM empty_applications;

--TEST3 -- Duplicate application_id yoxlanılması
SELECT 
    application_id,
    COUNT(*) AS duplicate_count
FROM applications
GROUP BY application_id
HAVING COUNT(*) > 1;
