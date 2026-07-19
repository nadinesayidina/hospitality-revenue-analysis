USE hospitality_revenue_analysis;

INSERT INTO dim_hotels
    (hotel_id, hotel_name, city, hotel_category, star_rating, total_rooms)
VALUES
    ('H001', 'Nusantara Grand Jakarta', 'Jakarta', 'Luxury', 5, 220),
    ('H002', 'Nusantara Central Jakarta', 'Jakarta', 'Business', 4, 180),
    ('H003', 'Nusantara Bay Bali', 'Bali', 'Luxury', 5, 210),
    ('H004', 'Nusantara Ubud Retreat', 'Bali', 'Resort', 5, 150),
    ('H005', 'Nusantara Surabaya Plaza', 'Surabaya', 'Business', 4, 170),
    ('H006', 'Nusantara Heritage Surabaya', 'Surabaya', 'Luxury', 5, 140),
    ('H007', 'Nusantara Bandung Heights', 'Bandung', 'Resort', 4, 160),
    ('H008', 'Nusantara Braga Bandung', 'Bandung', 'Business', 4, 135),
    ('H009', 'Nusantara Airport Jakarta', 'Jakarta', 'Business', 4, 155),
    ('H010', 'Nusantara Seminyak Bali', 'Bali', 'Resort', 5, 185),
    ('H011', 'Nusantara Tunjungan Surabaya', 'Surabaya', 'Business', 4, 145),
    ('H012', 'Nusantara Dago Bandung', 'Bandung', 'Luxury', 5, 130);
    
    SELECT COUNT(*) AS total_hotels
FROM dim_hotels;

INSERT INTO dim_rooms
    (room_id, room_class, price_factor, room_share)
VALUES
    ('RT1', 'Standard', 0.75, 0.43),
    ('RT2', 'Deluxe', 1.00, 0.31),
    ('RT3', 'Executive', 1.35, 0.18),
    ('RT4', 'Suite', 2.10, 0.08);


-- ============================================
-- IMPORT DIM_BOOKING_PLATFORMS
-- ============================================

INSERT INTO dim_booking_platforms
    (booking_platform, commission_rate, booking_share)
VALUES
    ('Direct Website', 0.00, 0.18),
    ('Walk-in', 0.00, 0.07),
    ('Traveloka', 0.17, 0.25),
    ('Tiket.com', 0.16, 0.16),
    ('Agoda', 0.18, 0.14),
    ('Booking.com', 0.18, 0.12),
    ('Corporate', 0.10, 0.08);
    
    SELECT COUNT(*) AS total_hotels
FROM dim_hotels;

SELECT COUNT(*) AS total_rooms
FROM dim_rooms;

USE hospitality_revenue_analysis;

DROP TABLE IF EXISTS stg_fact_bookings;
DROP TABLE IF EXISTS stg_fact_aggregated_bookings;

CREATE TABLE stg_fact_bookings (
    booking_id VARCHAR(20),
    customer_id VARCHAR(20),
    booking_date DATE,
    check_in_date DATE,
    check_out_date DATE,
    hotel_id VARCHAR(10),
    room_id VARCHAR(10),
    booking_platform VARCHAR(50),
    booking_status VARCHAR(20),
    guests INT,
    nights INT,
    lead_time_days INT,
    adr DECIMAL(15,2),
    gross_booking_value DECIMAL(15,2),
    realized_revenue DECIMAL(15,2),
    commission_amount DECIMAL(15,2),
    net_revenue DECIMAL(15,2),
    rating DECIMAL(3,1)
);

CREATE TABLE stg_fact_aggregated_bookings (
    check_in_date DATE,
    hotel_id VARCHAR(10),
    room_id VARCHAR(10),
    available_rooms INT,
    successful_bookings INT,
    checked_out_bookings INT,
    cancelled_bookings INT,
    no_show_bookings INT
);

SELECT COUNT(*) AS total_platforms
FROM dim_booking_platforms;

SELECT COUNT(*) AS total_dates
FROM dim_date;

SELECT * FROM dim_rooms;

SHOW TABLES;

SELECT COUNT(*) AS total_aggregated
FROM stg_fact_aggregated_bookings;

SELECT DATABASE();

SHOW TABLES LIKE 'stg_fact_aggregated_bookings';

SELECT *
FROM stg_fact_aggregated_bookings
LIMIT 5;

SELECT COUNT(*) AS total_staging
FROM stg_fact_aggregated_bookings;

SELECT COUNT(*) AS total_fact
FROM fact_aggregated_bookings;

INSERT INTO stg_fact_aggregated_bookings (
    check_in_date,
    hotel_id,
    room_id,
    available_rooms,
    successful_bookings,
    checked_out_bookings,
    cancelled_bookings,
    no_show_bookings
)
SELECT
    check_in_date,
    hotel_id,
    room_id,
    available_rooms,
    successful_bookings,
    checked_out_bookings,
    cancelled_bookings,
    no_show_bookings
FROM fact_aggregated_bookings;

SELECT COUNT(*) AS total_staging
FROM stg_fact_aggregated_bookings;

TRUNCATE TABLE stg_fact_aggregated_bookings;

INSERT INTO stg_fact_aggregated_bookings (
    check_in_date,
    hotel_id,
    room_id,
    available_rooms,
    successful_bookings,
    checked_out_bookings,
    cancelled_bookings,
    no_show_bookings
)
SELECT
    check_in_date,
    hotel_id,
    room_id,
    available_rooms,
    successful_bookings,
    checked_out_bookings,
    cancelled_bookings,
    no_show_bookings
FROM fact_aggregated_bookings;

SELECT COUNT(*) AS total_staging
FROM stg_fact_aggregated_bookings;

TRUNCATE TABLE stg_fact_aggregated_bookings;

SELECT COUNT(*) AS total_staging
FROM stg_fact_aggregated_bookings;

INSERT INTO stg_fact_aggregated_bookings (
    check_in_date,
    hotel_id,
    room_id,
    available_rooms,
    successful_bookings,
    checked_out_bookings,
    cancelled_bookings,
    no_show_bookings
)
SELECT
    check_in_date,
    hotel_id,
    room_id,
    available_rooms,
    successful_bookings,
    checked_out_bookings,
    cancelled_bookings,
    no_show_bookings
FROM fact_aggregated_bookings;

SELECT COUNT(*) AS total_staging
FROM stg_fact_aggregated_bookings;

TRUNCATE TABLE fact_aggregated_bookings;

INSERT INTO fact_aggregated_bookings (
    check_in_date,
    hotel_id,
    room_id,
    available_rooms,
    successful_bookings,
    checked_out_bookings,
    cancelled_bookings,
    no_show_bookings
)
SELECT
    check_in_date,
    hotel_id,
    room_id,
    available_rooms,
    successful_bookings,
    checked_out_bookings,
    cancelled_bookings,
    no_show_bookings
FROM stg_fact_aggregated_bookings;

SELECT COUNT(*) AS total_fact_aggregated
FROM fact_aggregated_bookings;

SELECT COUNT(*) AS total_fact_bookings
FROM fact_bookings;

SELECT COUNT(*) AS total_staging_bookings
FROM stg_fact_bookings;

SELECT COUNT(*) AS total_staging_bookings
FROM stg_fact_bookings;

DROP TABLE IF EXISTS stg_fact_bookings_raw;

CREATE TABLE stg_fact_bookings_raw (
    booking_id VARCHAR(50),
    customer_id VARCHAR(50),
    booking_date VARCHAR(30),
    check_in_date VARCHAR(30),
    check_out_date VARCHAR(30),
    hotel_id VARCHAR(20),
    room_id VARCHAR(20),
    booking_platform VARCHAR(100),
    booking_status VARCHAR(50),
    guests VARCHAR(20),
    nights VARCHAR(20),
    lead_time_days VARCHAR(20),
    adr VARCHAR(50),
    gross_booking_value VARCHAR(50),
    realized_revenue VARCHAR(50),
    commission_amount VARCHAR(50),
    net_revenue VARCHAR(50),
    rating VARCHAR(20)
);

SELECT COUNT(*) AS total_raw_bookings
FROM stg_fact_bookings_raw;

DESCRIBE stg_fact_bookings;

ALTER TABLE stg_fact_bookings
MODIFY rating DECIMAL(3,1) NULL;

TRUNCATE TABLE stg_fact_bookings;

TRUNCATE TABLE stg_fact_bookings;

SELECT COUNT(*) AS total_staging_bookings
FROM stg_fact_bookings;

UPDATE stg_fact_bookings
SET rating = NULL
WHERE rating = 0;

SET SQL_SAFE_UPDATES = 0;

UPDATE stg_fact_bookings
SET rating = NULL
WHERE rating = 0;

SET SQL_SAFE_UPDATES = 1;

SELECT
    COUNT(*) AS total_rows,
    SUM(rating IS NULL) AS null_ratings
FROM stg_fact_bookings;

INSERT INTO fact_bookings (
    booking_id,
    customer_id,
    booking_date,
    check_in_date,
    check_out_date,
    hotel_id,
    room_id,
    booking_platform,
    booking_status,
    guests,
    nights,
    lead_time_days,
    adr,
    gross_booking_value,
    realized_revenue,
    commission_amount,
    net_revenue,
    rating
)
SELECT
    booking_id,
    customer_id,
    booking_date,
    check_in_date,
    check_out_date,
    hotel_id,
    room_id,
    booking_platform,
    booking_status,
    guests,
    nights,
    lead_time_days,
    adr,
    gross_booking_value,
    realized_revenue,
    commission_amount,
    net_revenue,
    rating
FROM stg_fact_bookings;

SELECT COUNT(*) AS total_fact_bookings
FROM fact_bookings;

SELECT COUNT(*) AS total_fact_aggregated
FROM fact_aggregated_bookings;

SELECT
    booking_status,
    COUNT(*) AS total_bookings
FROM fact_bookings
GROUP BY booking_status;

SELECT COUNT(*) AS null_ratings
FROM fact_bookings
WHERE rating IS NULL;