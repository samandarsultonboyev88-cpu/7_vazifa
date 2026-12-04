CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(50),
    year INT,
    category VARCHAR(30)
);

INSERT INTO books (title, author, year, category) VALUES
('O''tkan kunlar', 'Abdulla Qodiriy', 1926, 'Tarixiy'),
('Kecha va kunduz', 'Cho''lpon', 1936, 'Roman'),
('Alkimyogar', 'Paulo Coelho', 1988, 'Falsafa'),
('1984', 'George Orwell', 1949, 'Fantastika'),
('Sariq devni minib', 'Xudoyberdi To''xtaboyev', 1968, 'Sarguzasht');


UPDATE books
SET year = 1989
WHERE id = 3;

DELETE FROM books
WHERE id = 5;

SELECT category, COUNT(*) AS books_count
FROM books
GROUP BY category;

CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    country VARCHAR(50)
);

INSERT INTO authors (name, country) VALUES
('Abdulla Qodiriy', 'O''zbekiston'),
('Cho''lpon', 'O''zbekiston'),
('Paulo Coelho', 'Braziliya'),
('George Orwell', 'Buyuk Britaniya');

ALTER TABLE books ADD COLUMN author_id INT;

UPDATE books SET author_id = 1 WHERE author = 'Abdulla Qodiriy';

UPDATE books SET author_id = 2 WHERE author = 'Cho''lpon';


UPDATE books SET author_id = 3 WHERE author = 'Paulo Coelho';


UPDATE books SET author_id = 4 WHERE author = 'George Orwell';



SELECT b.title, a.name AS author_name, b.year, b.category
FROM books b
JOIN authors a ON b.author_id = a.id;