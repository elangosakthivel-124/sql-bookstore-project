USE bookstore;

CREATE TABLE Books (
    Books_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    Book_stats VARCHAR(100),
    language VARCHAR(50),
    year INT UNIQUE,
    book_taken_by VARCHAR(50) default null,
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

INSERT INTO Books (name, Book_stats, language, year,book_taken_by) VALUES
('Adventures of Huckleberry Finn', 'Classic Novel', 'English', 1884,'francis'),
('Harry Potter and the Philosopher''s Stone', 'Fantasy Bestseller', 'English', 1997,null),
('Wings of Fire', 'Autobiography', 'English', 1999,null),
('Relativity: The Special and the General Theory', 'Science Text', 'German', 1916,null),
('I Know Why the Caged Bird Sings', 'Autobiography', 'English', 1969,'david'),
('The Alchemist', 'Philosophical Novel', 'Portuguese', 1988,null),
('Gitanjali', 'Poetry Collection', 'Bengali', 1910,null),
('A Tale of Two Cities', 'Historical Novel', 'English', 1859,null),
('The Diary of a Young Girl', 'Autobiography', 'Dutch', 1947,null),
('The Invisible Man', 'Science Fiction', 'English', 1897,null);



SELECT * 
FROM Books;

drop table Books;
truncate Books