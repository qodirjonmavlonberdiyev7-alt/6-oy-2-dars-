DROP DATABASE IF EXISTS school_db;
CREATE DATABASE school_db;
\c school_db;


CREATE TABLE talabalar (
    talaba_id SERIAL PRIMARY KEY,
    ism VARCHAR(100) NOT NULL,
    yosh INT CHECK (yosh BETWEEN 1 AND 100),
    kurs_id INT NOT NULL,
    baho INT CHECK (baho BETWEEN 0 AND 100)
);



CREATE TABLE oqituvchilar (
    teacher_id SERIAL PRIMARY KEY,
    ism VARCHAR(100) NOT NULL
);



INSERT INTO talabalar (ism, yosh, kurs_id, baho) VALUES
('Ali', 20, 1, 90),
('Vali', 22, 1, 88),
('Hasan', 19, 2, 70),
('Husan', 21, 2, 95),
('Jasur', 23, 1, 85),
('Bekzod', 18, 3, 92),
('Sarvar', 24, 3, 87),
('Javohir', 25, 2, 91),
('Aziz', 20, 1, 78),
('Islom', 19, 3, 89);



INSERT INTO oqituvchilar (ism) VALUES
('Rustam'),
('Dilmurod'),
('Dilshod'),
('Behruz'),
('Sherzod');



CREATE INDEX idx_talaba_id ON talabalar(talaba_id);
CREATE INDEX idx_teacher_id ON oqituvchilar(teacher_id);



SELECT kurs_id, ism, baho
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY kurs_id ORDER BY baho DESC) AS rn
    FROM talabalar
) t
WHERE rn <= 10;



SELECT kurs_id, AVG(baho) AS ortacha_baho
FROM talabalar
GROUP BY kurs_id
HAVING AVG(baho) > 85;



SELECT ism, 'talaba' AS shaxs_turi
FROM talabalar
UNION
SELECT ism, 'oqituvchi' AS shaxs_turi
FROM oqituvchilar;



SELECT *
FROM talabalar
WHERE yosh BETWEEN 18 AND 25;



SELECT *
FROM talabalar
WHERE ism LIKE '%o';

SELECT *
FROM oqituvchilar
WHERE ism ILIKE 'r%';



SELECT *
FROM oqituvchilar
ORDER BY teacher_id
OFFSET 19
LIMIT 5;
