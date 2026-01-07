CREATE TABLE publishers (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    founded_year INT,
    country VARCHAR(50)
);

CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    nationality VARCHAR(50)
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    description TEXT
);

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    publisher_id INT,
    publication_date DATE,
    isbn VARCHAR(13),
    price DECIMAL(10,2),
    stock INT DEFAULT 0,
    category_id INT,
    FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE book_authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    registration_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME,
    total_amount DECIMAL(10,2),
    status ENUM('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_id INT,
    book_id INT,
    quantity INT,
    price_per_unit DECIMAL(10,2),
    PRIMARY KEY (order_id, book_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

INSERT INTO publishers (name, founded_year, country) VALUES
('Penguin Books', 1935, 'United Kingdom'),
('Random House', 1927, 'United States'),
('HarperCollins', 1989, 'United States'),
('Simon & Schuster', 1924, 'United States'),
('Bloomsbury', 1986, 'United Kingdom');

INSERT INTO authors (first_name, last_name, birth_date, nationality) VALUES
('George', 'Orwell', '1903-06-25', 'British'),
('J.K.', 'Rowling', '1965-07-31', 'British'),
('Stephen', 'King', '1947-09-21', 'American'),
('Agatha', 'Christie', '1890-09-15', 'British'),
('Ernest', 'Hemingway', '1899-07-21', 'American');

INSERT INTO categories (name, description) VALUES
('Fiction', 'Fictional literature including novels and short stories'),
('Science Fiction', 'Fiction dealing with futuristic concepts and technology'),
('Mystery', 'Books involving crime solving and detective work'),
('Fantasy', 'Fiction featuring magical and supernatural elements'),
('Non-Fiction', 'Factual works including biographies and educational texts');

INSERT INTO books (title, publisher_id, publication_date, isbn, price, stock, category_id) VALUES
('1984', 1, '1949-06-08', '9780451524935', 12.99, 150, 1),
('Harry Potter and the Philosopher''s Stone', 2, '1997-06-26', '9780747532699', 24.99, 200, 4),
('The Shining', 3, '1977-01-28', '9780385121675', 18.99, 75, 1),
('Murder on the Orient Express', 4, '1934-01-01', '9780007119318', 14.99, 100, 3),
('The Old Man and the Sea', 5, '1952-09-01', '9780684801223', 11.99, 80, 1);

INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

INSERT INTO customers (first_name, last_name, email, phone, address, registration_date) VALUES
('John', 'Smith', 'john.smith@email.com', '555-0123', '123 Main St, City', '2023-01-15'),
('Mary', 'Johnson', 'mary.j@email.com', '555-0124', '456 Oak Ave, Town', '2023-02-20'),
('David', 'Williams', 'david.w@email.com', '555-0125', '789 Pine Rd, Village', '2023-03-25'),
('Sarah', 'Brown', 'sarah.b@email.com', '555-0126', '321 Elm St, City', '2023-04-30'),
('Michael', 'Davis', 'michael.d@email.com', '555-0127', '654 Maple Dr, Town', '2023-05-05');

INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES
(1, '2023-06-01 10:30:00', 37.98, 'Delivered'),
(2, '2023-06-02 11:45:00', 24.99, 'Shipped'),
(3, '2023-06-03 14:20:00', 33.98, 'Processing'),
(4, '2023-06-04 16:15:00', 14.99, 'Pending'),
(5, '2023-06-05 09:00:00', 11.99, 'Delivered');

INSERT INTO order_items (order_id, book_id, quantity, price_per_unit) VALUES
(1, 1, 1, 12.99),
(1, 2, 1, 24.99),
(2, 2, 1, 24.99),
(3, 3, 1, 18.99),
(3, 4, 1, 14.99),
(4, 4, 1, 14.99),
(5, 5, 1, 11.99);