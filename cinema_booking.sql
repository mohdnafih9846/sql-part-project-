-- =====================================================
-- Cinema Ticket Booking System
-- Route Upskill Academy - SQL Part Project
-- =====================================================

DROP DATABASE IF EXISTS cinema_db;
CREATE DATABASE cinema_db;
USE cinema_db;

-- -----------------------------------------------------
-- 1. Tables
-- -----------------------------------------------------

CREATE TABLE genres (
    genre_id    INT AUTO_INCREMENT PRIMARY KEY,
    genre_name  VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE languages (
    language_id    INT AUTO_INCREMENT PRIMARY KEY,
    language_name  VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE movies (
    movie_id      INT AUTO_INCREMENT PRIMARY KEY,
    title         VARCHAR(100) NOT NULL,
    genre_id      INT NOT NULL,
    language_id   INT NOT NULL,
    duration_min  SMALLINT NOT NULL CHECK (duration_min > 0),
    certificate   ENUM('U', 'UA', 'A') NOT NULL,
    release_date  DATE NOT NULL,
    FOREIGN KEY (genre_id)    REFERENCES genres(genre_id),
    FOREIGN KEY (language_id) REFERENCES languages(language_id)
);

CREATE TABLE screens (
    screen_id    INT AUTO_INCREMENT PRIMARY KEY,
    screen_name  VARCHAR(20) NOT NULL UNIQUE,
    total_seats  SMALLINT NOT NULL CHECK (total_seats > 0),
    screen_type  ENUM('Normal', '3D', 'IMAX') NOT NULL DEFAULT 'Normal'
);

CREATE TABLE shows (
    show_id       INT AUTO_INCREMENT PRIMARY KEY,
    movie_id      INT NOT NULL,
    screen_id     INT NOT NULL,
    show_date     DATE NOT NULL,
    show_time     TIME NOT NULL,
    ticket_price  DECIMAL(6,2) NOT NULL CHECK (ticket_price > 0),
    FOREIGN KEY (movie_id)  REFERENCES movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES screens(screen_id),
    UNIQUE (screen_id, show_date, show_time)   -- one screen, one show at a time
);

CREATE TABLE customers (
    customer_id  INT AUTO_INCREMENT PRIMARY KEY,
    full_name    VARCHAR(80) NOT NULL,
    phone        CHAR(10) NOT NULL UNIQUE,
    email        VARCHAR(100) UNIQUE
);

CREATE TABLE bookings (
    booking_id     INT AUTO_INCREMENT PRIMARY KEY,
    customer_id    INT NOT NULL,
    show_id        INT NOT NULL,
    seats_booked   TINYINT NOT NULL CHECK (seats_booked BETWEEN 1 AND 10),
    total_amount   DECIMAL(8,2) NOT NULL CHECK (total_amount > 0),
    booking_time   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status         ENUM('Confirmed', 'Cancelled') NOT NULL DEFAULT 'Confirmed',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (show_id)     REFERENCES shows(show_id)
);

CREATE TABLE payments (
    payment_id      INT AUTO_INCREMENT PRIMARY KEY,
    booking_id      INT NOT NULL UNIQUE,       -- one payment per booking
    payment_method  ENUM('UPI', 'Card', 'Cash') NOT NULL,
    amount          DECIMAL(8,2) NOT NULL CHECK (amount > 0),
    payment_date    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payment_status  ENUM('Paid', 'Refunded') NOT NULL DEFAULT 'Paid',
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

-- -----------------------------------------------------
-- 2. Data
-- -----------------------------------------------------

INSERT INTO genres (genre_name) VALUES
('Action'), ('Comedy'), ('Drama'), ('Thriller'), ('Romance');

INSERT INTO languages (language_name) VALUES
('Malayalam'), ('Hindi'), ('Tamil'), ('English'), ('Telugu');

INSERT INTO movies (title, genre_id, language_id, duration_min, certificate, release_date) VALUES
('Kerala Chase',      1, 1, 145, 'UA', '2026-10-15'),
('Chirichu Chirichu', 2, 1, 130, 'U',  '2026-10-22'),
('Monsoon Letters',   3, 2, 150, 'U',  '2026-10-01'),
('Dark Alley',        4, 4, 125, 'A',  '2026-11-01'),
('Premam Again',      5, 3, 140, 'UA', '2026-10-29');

INSERT INTO screens (screen_name, total_seats, screen_type) VALUES
('Screen 1', 120, 'Normal'),
('Screen 2', 100, 'Normal'),
('Screen 3',  80, '3D'),
('Screen 4', 150, 'IMAX'),
('Screen 5',  60, 'Normal');

INSERT INTO shows (movie_id, screen_id, show_date, show_time, ticket_price) VALUES
(1, 1, '2026-11-10', '18:30:00', 150.00),
(2, 2, '2026-11-10', '21:00:00', 200.00),
(3, 4, '2026-11-11', '15:00:00', 250.00),
(4, 3, '2026-11-11', '21:30:00', 180.00),
(5, 5, '2026-11-12', '10:30:00', 150.00),
(1, 4, '2026-11-12', '19:00:00', 220.00);

INSERT INTO customers (full_name, phone, email) VALUES
('Arun Kumar',   '9876543210', 'arun@example.com'),
('Fathima Rinsha','9847012345', 'fathima@example.com'),
('Rahul Menon',  '9946098765', 'rahul@example.com'),
('Sneha Nair',   '9495011223', 'sneha@example.com'),
('Anas Mohammed','9633044556', 'anas@example.com');

INSERT INTO bookings (customer_id, show_id, seats_booked, total_amount, booking_time, status) VALUES
(1, 1, 2, 300.00, '2026-11-08 10:15:00', 'Confirmed'),
(2, 2, 3, 600.00, '2026-11-08 12:40:00', 'Confirmed'),
(3, 3, 1, 250.00, '2026-11-09 09:05:00', 'Confirmed'),
(4, 4, 4, 720.00, '2026-11-09 11:30:00', 'Confirmed'),
(5, 5, 2, 300.00, '2026-11-09 14:20:00', 'Confirmed'),
(1, 6, 2, 440.00, '2026-11-09 16:00:00', 'Cancelled');

INSERT INTO payments (booking_id, payment_method, amount, payment_date, payment_status) VALUES
(1, 'UPI',  300.00, '2026-11-08 10:16:00', 'Paid'),
(2, 'Card', 600.00, '2026-11-08 12:41:00', 'Paid'),
(3, 'UPI',  250.00, '2026-11-09 09:06:00', 'Paid'),
(4, 'Cash', 720.00, '2026-11-09 11:35:00', 'Paid'),
(5, 'UPI',  300.00, '2026-11-09 14:21:00', 'Paid'),
(6, 'Card', 440.00, '2026-11-09 16:01:00', 'Refunded');

-- -----------------------------------------------------
-- 3. Show that database and data are in place
-- -----------------------------------------------------

SHOW DATABASES LIKE 'cinema_db';
SHOW TABLES;

SELECT * FROM genres;
SELECT * FROM languages;
SELECT * FROM movies;
SELECT * FROM screens;
SELECT * FROM shows;
SELECT * FROM customers;
SELECT * FROM bookings;
SELECT * FROM payments;

-- Row count of every table
SELECT 'genres' AS table_name, COUNT(*) AS total_rows FROM genres
UNION ALL SELECT 'languages', COUNT(*) FROM languages
UNION ALL SELECT 'movies',    COUNT(*) FROM movies
UNION ALL SELECT 'screens',   COUNT(*) FROM screens
UNION ALL SELECT 'shows',     COUNT(*) FROM shows
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'bookings',  COUNT(*) FROM bookings
UNION ALL SELECT 'payments',  COUNT(*) FROM payments;

-- Joined view to prove foreign keys work
SELECT b.booking_id, c.full_name, m.title, s.screen_name,
       sh.show_date, sh.show_time, b.seats_booked, b.total_amount,
       p.payment_method, p.payment_status
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN shows sh    ON b.show_id = sh.show_id
JOIN movies m    ON sh.movie_id = m.movie_id
JOIN screens s   ON sh.screen_id = s.screen_id
JOIN payments p  ON b.booking_id = p.booking_id;
