USE bookstore;

CREATE TABLE mangas (
    manga_id INT PRIMARY KEY AUTO_INCREMENT,
    manga_name VARCHAR(100),
    Book_stats VARCHAR(100),
    language VARCHAR(50),
    year INT
);

INSERT INTO mangas (manga_name, Book_stats, language, year) VALUES
('Naruto', 'Completed', 'Japanese', 1997),
('One Piece', 'Ongoing', 'Japanese', 1997),
('Attack on Titan', 'Completed', 'Japanese', 1999),
('Death Note', 'Completed', 'Japanese', 1999),
('Fullmetal Alchemist', 'Completed', 'Japanese', 1916),
('Dragon Ball', 'Completed', 'Japanese', 1884),
('My Hero Academia', 'Ongoing', 'Japanese', 1969),
('Demon Slayer', 'Completed', 'Japanese', 1910),
('Black Clover', 'Ongoing', 'Japanese', 2015),
('Bleach', 'Completed', 'Japanese', 1897);


SELECT *
FROM mangas;

drop table mangas;
truncate mangas