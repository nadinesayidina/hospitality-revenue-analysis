USE hospitality_revenue_analysis;

-- =========================================================
-- 1. DROP EXISTING TABLES
-- Drop fact tables first because they reference dimensions
-- =========================================================

DROP TABLE IF EXISTS fact_aggregated_bookings;
DROP TABLE IF EXISTS fact_bookings;
DROP TABLE IF EXISTS dim_booking_platforms;
DROP TABLE IF EXISTS dim_rooms;
DROP TABLE IF EXISTS dim_hotels;
DROP TABLE IF EXISTS dim_date;


-- =========================================================
-- 2. DATE DIMENSION
-- =========================================================

CREATE TABLE dim_date (
    full_date DATE PRIMARY KEY,
    date_label VARCHAR(20),
    month_short VARCHAR(10),
    month_name VARCHAR(15),
    year_number INT,
    day_name VARCHAR(15),
    day_type VARCHAR(10),
    week_no INT,
    week_label VARCHAR(15),
    year_month_label VARCHAR(10),
    month_no INT
);


-- =========================================================
-- 3. HOTEL DIMENSION
-- =========================================================

CREATE TABLE dim_hotels (
    hotel_id VARCHAR(10) PRIMARY KEY,
    hotel_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    hotel_category VARCHAR(30),
    star_rating INT,
    total_rooms INT,

    CONSTRAINT chk_hotel_star_rating
        CHECK (star_rating BETWEEN 1 AND 5),

    CONSTRAINT chk_hotel_total_rooms
        CHECK (total_rooms >= 0)
);


-- =========================================================
-- 4. ROOM DIMENSION
-- =========================================================

CREATE TABLE dim_rooms (
    room_id VARCHAR(10) PRIMARY KEY,
    room_class VARCHAR(30) NOT NULL,
    price_factor DECIMAL(5,2),
    room_share DECIMAL(5,2),

    CONSTRAINT chk_room_price_factor
        CHECK (price_factor >= 0),

    CONSTRAINT chk_room_share
        CHECK (room_share BETWEEN 0 AND 1)
);


-- =========================================================
-- 5. BOOKING PLATFORM DIMENSION
-- =========================================================

CREATE TABLE dim_booking_platforms (
    booking_platform VARCHAR(50) PRIMARY KEY,
    commission_rate DECIMAL(5,2),
    booking_share DECIMAL(5,2),

    CONSTRAINT chk_platform_commission_rate
        CHECK (commission_rate BETWEEN 0 AND 1),

    CONSTRAINT chk_platform_booking_share
        CHECK (booking_share BETWEEN 0 AND 1)
);


-- =========================================================
-- 6. BOOKING FACT TABLE
-- =========================================================

CREATE TABLE fact_bookings (
    booking_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),

    booking_date DATE NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,

    hotel_id VARCHAR(10) NOT NULL,
    room_id VARCHAR(10) NOT NULL,
    booking_platform VARCHAR(50) NOT NULL,
    booking_status VARCHAR(20) NOT NULL,

    guests INT,
    nights INT,
    lead_time_days INT,

    adr DECIMAL(15,2),
    gross_booking_value DECIMAL(15,2),
    realized_revenue DECIMAL(15,2),
    commission_amount DECIMAL(15,2),
    net_revenue DECIMAL(15,2),
    rating DECIMAL(3,1),

    CONSTRAINT fk_bookings_hotel
        FOREIGN KEY (hotel_id)
        REFERENCES dim_hotels(hotel_id),

    CONSTRAINT fk_bookings_room
        FOREIGN KEY (room_id)
        REFERENCES dim_rooms(room_id),

    CONSTRAINT fk_bookings_platform
        FOREIGN KEY (booking_platform)
        REFERENCES dim_booking_platforms(booking_platform),

    CONSTRAINT fk_bookings_date
        FOREIGN KEY (check_in_date)
        REFERENCES dim_date(full_date),

    CONSTRAINT chk_booking_dates
        CHECK (check_out_date > check_in_date),

    CONSTRAINT chk_booking_guests
        CHECK (guests > 0),

    CONSTRAINT chk_booking_nights
        CHECK (nights > 0),

    CONSTRAINT chk_booking_lead_time
        CHECK (lead_time_days >= 0),

    CONSTRAINT chk_booking_adr
        CHECK (adr >= 0),

    CONSTRAINT chk_booking_revenue
        CHECK (
            gross_booking_value >= 0
            AND realized_revenue >= 0
            AND commission_amount >= 0
            AND net_revenue >= 0
        ),

    CONSTRAINT chk_booking_rating
        CHECK (rating IS NULL OR rating BETWEEN 1 AND 5),

    INDEX idx_bookings_check_in_date (check_in_date),
    INDEX idx_bookings_hotel_id (hotel_id),
    INDEX idx_bookings_room_id (room_id),
    INDEX idx_bookings_platform (booking_platform),
    INDEX idx_bookings_status (booking_status)
);


-- =========================================================
-- 7. AGGREGATED BOOKING FACT TABLE
-- =========================================================

CREATE TABLE fact_aggregated_bookings (
    check_in_date DATE NOT NULL,
    hotel_id VARCHAR(10) NOT NULL,
    room_id VARCHAR(10) NOT NULL,

    available_rooms INT NOT NULL,
    successful_bookings INT NOT NULL,
    checked_out_bookings INT NOT NULL,
    cancelled_bookings INT NOT NULL,
    no_show_bookings INT NOT NULL,

    PRIMARY KEY (
        check_in_date,
        hotel_id,
        room_id
    ),

    CONSTRAINT fk_aggregated_date
        FOREIGN KEY (check_in_date)
        REFERENCES dim_date(full_date),

    CONSTRAINT fk_aggregated_hotel
        FOREIGN KEY (hotel_id)
        REFERENCES dim_hotels(hotel_id),

    CONSTRAINT fk_aggregated_room
        FOREIGN KEY (room_id)
        REFERENCES dim_rooms(room_id),

    CONSTRAINT chk_aggregated_values
        CHECK (
            available_rooms >= 0
            AND successful_bookings >= 0
            AND checked_out_bookings >= 0
            AND cancelled_bookings >= 0
            AND no_show_bookings >= 0
        ),

    CONSTRAINT chk_aggregated_booking_total
        CHECK (
            checked_out_bookings
            + cancelled_bookings
            + no_show_bookings
            = successful_bookings
        ),

    CONSTRAINT chk_successful_vs_available
        CHECK (successful_bookings <= available_rooms),

    INDEX idx_aggregated_hotel_id (hotel_id),
    INDEX idx_aggregated_room_id (room_id)
);


-- =========================================================
-- 8. VERIFY TABLES
-- =========================================================

SHOW TABLES;