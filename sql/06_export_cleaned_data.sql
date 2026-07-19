USE hospitality_revenue_analysis;

-- =========================================================
-- 1. FINAL BOOKING DATASET FOR POWER BI
-- =========================================================
DESCRIBE fact_bookings;
USE hospitality_revenue_analysis;

DROP VIEW IF EXISTS vw_booking_analysis;

CREATE VIEW vw_booking_analysis AS
SELECT
    f.booking_id,
    f.booking_date,
    f.check_in_date,
    f.check_out_date,

    YEAR(d.full_date) AS year_number,
    MONTH(d.full_date) AS month_number,
    MONTHNAME(d.full_date) AS month_name,
    DATE_FORMAT(d.full_date, '%Y-%m') AS year_month_label,
    WEEK(d.full_date, 1) AS week_number,
    DAYNAME(d.full_date) AS day_name,

    CASE
        WHEN DAYOFWEEK(d.full_date) IN (1, 7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,

    h.hotel_id,
    h.hotel_name,
    h.city,
    h.hotel_category,
    h.total_rooms,

    r.room_id,
    r.room_class,

    f.booking_platform,
    f.booking_status,

f.guests AS number_of_guests,
    f.nights,
    f.lead_time_days,

    f.adr,
    f.gross_booking_value,
    f.realized_revenue,
    f.commission_amount,
    f.net_revenue,
    f.rating,

    CASE
        WHEN f.booking_status = 'Checked Out' THEN 1
        ELSE 0
    END AS is_checked_out,

    CASE
        WHEN f.booking_status = 'Cancelled' THEN 1
        ELSE 0
    END AS is_cancelled,

    CASE
        WHEN f.booking_status = 'No Show' THEN 1
        ELSE 0
    END AS is_no_show,

    CASE
        WHEN f.lead_time_days <= 7 THEN '0-7 Days'
        WHEN f.lead_time_days <= 30 THEN '8-30 Days'
        WHEN f.lead_time_days <= 90 THEN '31-90 Days'
        ELSE '90+ Days'
    END AS lead_time_group,

    CASE
        WHEN f.rating IS NULL THEN 'Not Rated'
        WHEN f.rating < 3 THEN 'Low'
        WHEN f.rating < 4 THEN 'Average'
        ELSE 'High'
    END AS rating_category

FROM fact_bookings f
JOIN dim_hotels h
    ON f.hotel_id = h.hotel_id
JOIN dim_rooms r
    ON f.room_id = r.room_id
JOIN dim_date d
    ON f.check_in_date = d.full_date;
    
    SELECT COUNT(*) AS total_rows
FROM vw_booking_analysis;

-- =========================================================
-- 2. FINAL OCCUPANCY DATASET FOR POWER BI
-- =========================================================

DESCRIBE fact_aggregated_bookings;

DROP VIEW IF EXISTS vw_occupancy_analysis;

CREATE VIEW vw_occupancy_analysis AS
SELECT
    fa.check_in_date AS full_date,

    YEAR(fa.check_in_date) AS year_number,
    MONTH(fa.check_in_date) AS month_number,
    MONTHNAME(fa.check_in_date) AS month_name,
    DATE_FORMAT(fa.check_in_date, '%Y-%m') AS year_month_label,
    WEEK(fa.check_in_date, 1) AS week_number,
    DAYNAME(fa.check_in_date) AS day_name,

    CASE
        WHEN DAYOFWEEK(fa.check_in_date) IN (1, 7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,

    h.hotel_id,
    h.hotel_name,
    h.city,
    h.hotel_category,

    r.room_id,
    r.room_class,

    fa.available_rooms,
    fa.successful_bookings,
    fa.checked_out_bookings,
    fa.cancelled_bookings,
    fa.no_show_bookings,

    ROUND(
        fa.successful_bookings /
        NULLIF(fa.available_rooms, 0) * 100,
        2
    ) AS occupancy_rate_percent,

    ROUND(
        fa.cancelled_bookings /
        NULLIF(fa.successful_bookings, 0) * 100,
        2
    ) AS cancellation_rate_percent,

    ROUND(
        fa.no_show_bookings /
        NULLIF(fa.successful_bookings, 0) * 100,
        2
    ) AS no_show_rate_percent

FROM fact_aggregated_bookings fa

JOIN dim_hotels h
    ON fa.hotel_id = h.hotel_id

JOIN dim_rooms r
    ON fa.room_id = r.room_id;
    
    SELECT COUNT(*) AS total_rows
FROM vw_occupancy_analysis;


-- =========================================================
-- 3. HOTEL PERFORMANCE SUMMARY
-- =========================================================

DROP VIEW IF EXISTS vw_hotel_performance;

CREATE VIEW vw_hotel_performance AS
SELECT
    h.hotel_id,
    h.hotel_name,
    h.city,
    h.hotel_category,

    COUNT(f.booking_id) AS total_bookings,

    SUM(f.booking_status = 'Checked Out')
        AS checked_out_bookings,

    SUM(f.booking_status = 'Cancelled')
        AS cancelled_bookings,

    SUM(f.booking_status = 'No Show')
        AS no_show_bookings,

    ROUND(SUM(f.realized_revenue), 2)
        AS realized_revenue,

    ROUND(SUM(f.commission_amount), 2)
        AS commission_amount,

    ROUND(SUM(f.net_revenue), 2)
        AS net_revenue,

    ROUND(AVG(f.adr), 2)
        AS average_adr,

    ROUND(AVG(f.rating), 2)
        AS average_rating,

    ROUND(
        SUM(f.booking_status = 'Cancelled') /
        NULLIF(COUNT(f.booking_id), 0) * 100,
        2
    ) AS cancellation_rate_percent

FROM dim_hotels h

LEFT JOIN fact_bookings f
    ON h.hotel_id = f.hotel_id

GROUP BY
    h.hotel_id,
    h.hotel_name,
    h.city,
    h.hotel_category;
    
    SELECT *
FROM vw_hotel_performance
ORDER BY net_revenue DESC;


-- =========================================================
-- 4. PLATFORM PERFORMANCE SUMMARY
-- =========================================================

DROP VIEW IF EXISTS vw_platform_performance;

CREATE VIEW vw_platform_performance AS
SELECT
    booking_platform,

    COUNT(*) AS total_bookings,

    SUM(booking_status = 'Checked Out')
        AS checked_out_bookings,

    SUM(booking_status = 'Cancelled')
        AS cancelled_bookings,

    SUM(booking_status = 'No Show')
        AS no_show_bookings,

    ROUND(SUM(realized_revenue), 2)
        AS realized_revenue,

    ROUND(SUM(commission_amount), 2)
        AS commission_amount,

    ROUND(SUM(net_revenue), 2)
        AS net_revenue,

    ROUND(AVG(adr), 2)
        AS average_adr,

    ROUND(
        SUM(booking_status = 'Cancelled') /
        NULLIF(COUNT(*), 0) * 100,
        2
    ) AS cancellation_rate_percent,

    ROUND(
        SUM(commission_amount) /
        NULLIF(SUM(realized_revenue), 0) * 100,
        2
    ) AS effective_commission_rate_percent

FROM fact_bookings

GROUP BY booking_platform;

SELECT *
FROM vw_platform_performance
ORDER BY net_revenue DESC;

-- =========================================================
-- 5. VERIFY CREATED VIEWS
-- =========================================================

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

SELECT
    'vw_booking_analysis' AS view_name,
    COUNT(*) AS total_rows
FROM vw_booking_analysis

UNION ALL

SELECT
    'vw_occupancy_analysis',
    COUNT(*)
FROM vw_occupancy_analysis

UNION ALL

SELECT
    'vw_hotel_performance',
    COUNT(*)
FROM vw_hotel_performance

UNION ALL

SELECT
    'vw_platform_performance',
    COUNT(*)
FROM vw_platform_performance;
