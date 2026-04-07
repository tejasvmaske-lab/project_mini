-- Create the database
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- Create the users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'student') DEFAULT 'student'
);

-- Create the books table
CREATE TABLE IF NOT EXISTS books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    genre VARCHAR(50),
    status ENUM('available', 'issued') DEFAULT 'available'
);

-- Create the issued_books table
CREATE TABLE IF NOT EXISTS issued_books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    book_id INT,
    issue_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    return_date TIMESTAMP NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE CASCADE
);

-- Insert a default admin account
INSERT IGNORE INTO users (full_name, email, password, role) 
VALUES ('Admin User', 'admin@library.com', 'admin123', 'admin');

-- Insert some sample books
INSERT IGNORE INTO books (title, author, isbn, genre, status) VALUES 
('The Great Gatsby', 'F. Scott Fitzgerald', '9780743273565', 'Classic', 'available'),
('1984', 'George Orwell', '9780451524935', 'Dystopian', 'available'),
('The Hobbit', 'J.R.R. Tolkien', '9780547928227', 'Fantasy', 'available');
