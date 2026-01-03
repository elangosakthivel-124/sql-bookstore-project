create database customers;
use customers;
CREATE TABLE Users(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    cus_name VARCHAR(100),
    age int not null,
    language VARCHAR(50)
    );
    
INSERT INTO Users (cus_name, age, language) VALUES
('Arun Kumar', 28, 'Tamil'),
('Priya Sharma', 32, 'Hindi'),
('John Smith', 25, 'English'),
('Mei Ling', 30, 'Mandarin'),
('Carlos Lopez', 35, 'Spanish'),
('Fatima Ali', 27, 'Arabic'),
('Olga Ivanova', 40, 'Russian'),
('Hiro Tanaka', 29, 'Japanese'),
('Marie Dubois', 33, 'French'),
('Hans Müller', 38, 'German');

select * from Users;

SELECT u.cus_name, u.age, u.language, b.name as book_name,b.language,b.Books_id as cus_no
FROM users u
join bookstore.books b on b.books_id = u.customer_id
order by u.cus_name; -- [inorder to mix to database column we can use this method]

drop table users;
truncate users