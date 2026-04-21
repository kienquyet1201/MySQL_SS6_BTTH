CREATE DATABASE IF NOT EXISTS Baitaptonghop;
USE Baitaptonghop;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100) NOT NULL
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(100) NOT NULL,
    star_rating TINYINT CHECK (star_rating BETWEEN 1 AND 5)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    hotel_id INT NOT NULL,
    total_price BIGINT NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

CREATE INDEX idx_booking_status ON Bookings(status);

INSERT INTO Users (user_name) VALUES
('Nguyễn Văn A'), ('Trần Thị B'), ('Lê Văn C'), ('Phạm Văn D');

INSERT INTO Hotels (hotel_name, star_rating) VALUES
('Vinpearl Resort', 5), ('InterContinental', 5), ('Novotel', 4), ('Ibis Hotel', 3);

INSERT INTO Bookings (user_id, hotel_id, total_price, status) VALUES
(1, 1, 30000000, 'COMPLETED'),
(1, 2, 25000000, 'COMPLETED'),  
(1, 3, 20000000, 'COMPLETED'),
(2, 1, 40000000, 'COMPLETED'),
(2, 1, -5000000, 'COMPLETED'), 
(2, 4, 15000000, 'COMPLETED'),
(3, 2, 20000000, 'COMPLETED'),
(3, 3, 10000000, 'PENDING'),    
(4, 3, 60000000, 'COMPLETED'),
(4, 4, 10000000, 'COMPLETED');

WITH CustomerSpending AS (
    SELECT 
        u.user_id,
        u.user_name AS customer_name,
        h.star_rating, 
        SUM(b.total_price) AS total_spent
    FROM Users u
    INNER JOIN Bookings b ON u.user_id = b.user_id
    INNER JOIN Hotels h ON b.hotel_id = h.hotel_id
    WHERE b.status = 'COMPLETED' 
      AND b.total_price > 0
    GROUP BY u.user_id, u.user_name, h.star_rating
)
SELECT 
    customer_name, 
    star_rating, 
    total_spent
FROM CustomerSpending
WHERE total_spent > 50000000
ORDER BY star_rating DESC, total_spent DESC;
