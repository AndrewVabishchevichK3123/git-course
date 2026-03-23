-- Create database
CREATE DATABASE IF NOT EXISTS books_db;
USE books_db;

-- Authors table
CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    birth_date DATE,
    country VARCHAR(100)
);

-- Categories table
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Books table
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    author_id INT NOT NULL,
    category_id INT,
    publication_date DATE,
    isbn VARCHAR(20) UNIQUE,
    pages INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Insert sample data
INSERT INTO authors (name, country) VALUES ('George Orwell', 'UK');
INSERT INTO categories (name) VALUES ('Fiction'), ('Science Fiction'), ('Mystery');
INSERT INTO books (title, author_id, category_id, publication_date, isbn, pages) 
VALUES ('1984', 1, 2, '1949-06-08', '978-0451524935', 328);