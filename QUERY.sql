CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    role VARCHAR(50) NOT NULL CHECK (role IN('Ticket Manager', 'Football Fan')),
    phone_number VARCHAR(20)
);

CREATE TABLE matches (
    match_id SERIAL PRIMARY KEY,
    fixture VARCHAR(150) NOT NULL,
    tournament_category VARCHAR(100) NOT NULL,
    base_ticket_price DECIMAL(10,2) NOT NULL CHECK ( base_ticket_price >= 0),
    match_status VARCHAR(50) NOT NULL CHECK( match_status IN ('Available', 'Selling Fast', 'Sold Out', 'Postponed'))
);

CREATE TABLE bookings (
    booking_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES Users(user_id) ON DELETE CASCADE,
    match_id INT NOT NULL REFERENCES matches(match_id) ON DELETE CASCADE,
    seat_number VARCHAR(20),
    payment_status VARCHAR(20) CHECK (payment_status IN ('Pending', 'Confirmed', 'Cancelled', 'Refunded')),
    total_cost DECIMAL(10, 2) NOT NULL CHECK (total_cost >= 0),
    CONSTRAINT unique_match_seat UNIQUE (match_id, seat_number)
    );

-- Query 1

SELECT match_id, fixture, base_ticket_price FROM matches WHERE tournament_category = 'Champions League' AND match_status = 'Available';

-- Query 2

SELECT user_id, full_name, email FROM users WHERE full_name LIKE 'Tanvir%' OR full_name ILIKE '%Haque%';

-- Query 3

SELECT booking_id, user_id , match_id, COALESCE(payment_status , 'Action required') AS systematic_status FROM bookings WHERE payment_status IS NULL;

-- Query 4

SELECT b.booking_id, u.full_name, m.fixture, b.total_cost FROM users AS u INNER JOIN bookings AS b ON u.user_id = b.user_id
INNER JOIN matches AS m ON b.match_id = m.match_id;

-- Query 5

SELECT u.user_id, u.full_name, b.booking_id FROM users AS u LEFT JOIN bookings AS b ON u.user_id = b.user_id;

-- Query 6

SELECT booking_id, match_id, total_cost FROM bookings WHERE total_cost > (SELECT AVG(total_cost) FROM bookings);

-- Query 7

SELECT match_id, fixture, base_ticket_price FROM matches ORDER BY base_ticket_price DESC 
LIMIT 2 OFFSET 1;