CREATE DATABASE bookstore;
USE bookstore;

CREATE TABLE authors (
    author_id varchar(100) PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) ,
    email VARCHAR(100) ,
    country VARCHAR(50) ,
    age INT 
);

INSERT INTO authors(name,email,country,age) VALUES -- [inorder to add this user data in table you can use this insert*]
('Mark Twain', 'mark@mail.com', 'USA', 74),
('JK Rowling', 'jkrowling@mail.com', 'UK', 58),
('APJ Abdul Kalam', 'apj@mail.com', 'India', 83),
('Albert Einstein', 'einstein@mail.com', 'Germany', 76),
('Maya Angelou', 'maya@mail.com', 'USA', 86),
('Paulo Coelho', 'paulo@mail.com', 'Brazil', 76),
('Rabindranath Tagore', 'tagore@mail.com', 'India', 80),
('Charles Dickens', 'dickens@mail.com', 'UK', 58),
('vent wiilam', 'vent11@mail.com', 'UKS', 71);


SELECT * FROM authors; -- [inorder to create a table with every coloumn use *]

SELECT name, country FROM authors; -- [inorder to create a table with with specified coloumn use this tabl_name]

SELECT name, age FROM authors ORDER BY age ASC; -- if you want you can use desc [desecnding]

SELECT name, country, age FROM authors  
WHERE age > 70; -- in order to look for a specific data you can use where function by applying condition

SELECT author_id, name, country, age FROM authors  
LIMIT 7; -- in order limit the rows number when you search inbetween user data

UPDATE authors
SET name = 'elango',
country = 'india',
age = 91
WHERE author_id = 9; -- in order replace  the user data on table 

INSERT INTO authors(name, email, country, age) VALUES
('Daniel De Nathieal', 'daniel@mail.com', 'France', 65); -- [inorder to update this user data in existing tabletable you can use this insertinto]
SELECT * FROM authors;

SELECT name, country, age FROM authors  
WHERE age > 70 AND country = 'india'; -- [inorder to filter user data where by using multiple conditions "and"]

SELECT name, country, age FROM authors  
WHERE age > 70 OR country = 'india'; -- [inorder to filter user data where by using multiple conditions "or"]

SELECT name, country, age FROM authors  
WHERE NOT age > 70; -- [inorder to filter user data using "where not"]


SELECT name, country, age FROM authors  
WHERE country = 'india' or country = 'USA'; -- [inorder to filter user data using appying 2 user different coloumn"]

SELECT name, country, age FROM authors  
WHERE country in ('uk','india');  -- [inorder to filter the data by using user data]

SELECT name, country, age FROM authors  
WHERE age between 70 and 80;  -- [inorder to filter the data by using user data and  "BETWEEN"function]


SELECT name, country, age FROM authors  
WHERE name like 'm%'; -- [inorder to filter the data by using user data and  "LIKE"function what is thw word you enter in front of "m%" it will filter all m start letter]

SELECT name, country, age FROM authors  
WHERE name like '%m';  -- [inorder to filter the data by using user data and  "LIKE"function what is thw word you enter in front of "m%" it will filter all m last letter

SELECT name, country, age FROM authors  
WHERE name like '%m%'; -- [inorder to filter the data by using user data and  "LIKE"function what is thw word you enter in front of "%m%" it will filter all m letter]

SELECT name, country, age FROM authors  
WHERE name regexp '^vent'; -- [inorder to filter the data by using user data and  "regexp"function what is the word you enter in after of "^vent%" it will filter all vent word]

SELECT name, country, age FROM authors  
WHERE name regexp 'vent| kalam|maya'; -- [inorder to filter the data by using user data and  "regexp"function what is the word you enter in after of "vent kalam maya"]


SELECT name, country, age FROM authors  
WHERE name regexp 'angelou$'; -- [inorder to filter the data by using user data and  "regexp"function what is the word you enter in after of "angelou" it will filter all words ended with angelou]

SELECT name, country, age FROM authors  
WHERE name regexp '^vent|kalam$|^maya'; -- [inorder to filter the data by using user data and  "regexp"function what is the word you enter in after of "vent|kalam|maya" it will filter all words and rpovide the user data]

SELECT name, country, age FROM authors  
WHERE age is not null;  -- [inorder to filter the data by using function "not null"]

SELECT name, country, age FROM authors  
WHERE age is null;  -- [inorder to filter the data by using function "null"]

select a.author_id, a.name, a.email,b.year from authors a,books b;  -- [in order to join the different table coloumn you can use this method]

select a.author_id, a.name, b.name as book_name, a.email,b.year from authors a
join books b on a.author_id = b.books_id;  -- [in order to join the different table and join two coloumn  into one you can use this method]

SELECT a.name,b.book_taken_by as points
FROM authors a
JOIN books b  ON a.author_id = b.book_taken_by; -- [its show the condition is is true that why its show no value]

SELECT m.manga_id, m.manga_name, m.language, b.year
FROM mangas AS m
JOIN Books AS b ON b.year = m.year; -- [inorder to replace a  two coloumn in table .a forign key hould be used amoong the database inisside , you unable to use forign key to connect two different databse in sql]
 
 SELECT *
FROM mangas
where year is null;


ALTER TABLE mangas DROP FOREIGN KEY mangas_ibfk_1; -- [in order to drop the froiegn key use this command]

TRUNCATE TABLE authors;

DROP TABLE authors;
