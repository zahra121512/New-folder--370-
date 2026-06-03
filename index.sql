CREATE TABLE IF NOT EXISTS Restaurant (
name TEXT,
neighborhood TEXT,
cuisine TEXT,
review REAL,
price TEXCT,
health TEXT
);

INSERT INTO Restaurant (name, neighborhood, cuisine, review, price, health) VALUES
('peter', 'manhattan', 'italian', 4.5, '$$$', 'A'),
('michael', 'brooklyn', 'chinese', 4.0, '$$', 'B'),
('susan', 'queens', 'mexican', 3.5, '$', 'C'),
('john', 'bronx', 'american', 4.2, '$$$', 'A'),
('lisa', 'staten island', 'indian', 4.8, '$$$', 'B'),
('david', 'manhattan', 'italian', 4.0, '$$$', 'B'),
('emily', 'brooklyn', 'chinese', 3.8, '$$', 'A'),
('michael', 'queens', 'mexican', 3.2, '$', 'B'),
('susan', 'bronx', 'american', 4.5, '$$$', 'B'),
('john', 'staten island', 'indian', 4.9, '$$$', 'A');

SELECT DISTINCT neighborhood
FROM Restaurant;

SELECT DISTINCT cuisine
FROM Restaurant;

SELECT *
FROM Restaurant
WHERE cuisine = 'Chinese';

SELECT *
FROM Restaurant
WHERE review >= 4.0;

SELECT *
FROM Restaurant
WHERE cuisine = 'Italian' AND 
price IN ('$$', '$$$');

SELECT *
FROM Restaurant
WHERE name LIKE '%Candy%';

SELECT *
FROM Restaurant
WHERE neighborhood IN ('Midtown', 'Downtown', 'chinatown');

SELECT *
FROM Restaurant
WHERE health = '' OR health IS NULL;

SELECT *
FROM Restaurant
ORDER BY review DESC
LIMIT 4;