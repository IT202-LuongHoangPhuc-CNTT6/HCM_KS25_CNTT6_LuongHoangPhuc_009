CREATE DATABASE Flights;
USE flights;

CREATE TABLE passengers (
    passenger_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL
); 

CREATE TABLE airlines (
    airline_id VARCHAR(5) PRIMARY KEY,
    airline_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE flights (
    flight_id VARCHAR(5) PRIMARY KEY,
    route_name VARCHAR(100) UNIQUE,
    airline_id VARCHAR(5),
    ticket_price DECIMAL(10,2) CHECK(ticket_price >= 0),
    available_seats INT NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES airlines(airline_id)
);

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    passenger_id VARCHAR(5),
    flight_id VARCHAR(5),
    status VARCHAR(20) ,
    booking_date DATE,
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id),
	FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);

INSERT INTO passengers (passenger_id, full_name, email, phone)
VALUES
('P01', 'Trần Văn Bình', 'binh.tv@gmail.com', 0981111111),
('P02', 'Lê Thị Hoa', 'hoa.lt@gmail.com', 0982222222),
('P03', 'Nguyễn Trọng Tuấn', 'tuan.nt@gmail.com', 0983333333),
('P04', 'Hoàng Minh Châu', 'chau.hm@gmail.com', 0984444444),
('P05', 'Đinh Kiều Oanh', 'oanh.dk@gmail.com', 0985555555);

INSERT INTO airlines 
VALUES 
('A01','Vietnam Airlines'),
('A02','VietJet Air'),
('A03','Bamboo Airways'),
('A04','Pacific Airlines');

INSERT INTO Flights (flight_id, route_name, airline_id, ticket_price, available_seats)
VALUES
('F01', 'HN-HCM', 'A01', 2500000, 50),
('F02', 'HN-DN', 'A01', 1500000, 30),
('F03', 'HCM-DN', 'A02', 1200000, 40),
('F04', 'HN-PQ', 'A03', 3000000, 20),
('F05', 'HCM-DL', 'A04', 1000000, 15);

INSERT INTO bookings 
VALUES
(1, 'P01', 'F01', 'Booked', '2025-10-01'),
(2, 'P02', 'F03', 'Boarded', '2025-10-02'),
(3, 'P01', 'F02', 'Boarded', '2025-10-03'),
(4, 'P04', 'F05', 'Cancelled', '2025-10-04'),
(5, 'P05', 'F01', 'Booked', '2025-10-05');

UPDATE flights 
SET available_seats = available_seats + 10 , ticket_price = ticket_price * 1.05
WHERE route_name = 'HN-PQ';

UPDATE passengers
SET phone = 0999999999
WHERE passenger_id = 'P03';

SET SQL_SAFE_UPDATES = 0;
DELETE FROM bookings 
WHERE status = 'Cancelled' and booking_date < '2025-10-03';
SET SQL_SAFE_UPDATES = 1;

SELECT flight_id, route_name, ticket_price
FROM Flights
WHERE ticket_price between 1200000 and 2500000 
AND available_seats > 0; 

SELECT full_name, email
FROM  passengers
WHERE full_name LIKE ('Trần%');

SELECT booking_id, passenger_id, booking_date
FROM bookings
ORDER BY booking_date DESC;

SELECT flight_id, ticket_price 
FROM Flights 
ORDER BY ticket_price DESC LIMIT 3 ;


SELECT bookings.booking_id, passengers.full_name, Flights.route_name, bookings.booking_date
FROM bookings, passengers, Flights
WHERE bookings.status = 'Booked';








