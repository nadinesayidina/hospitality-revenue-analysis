USE hospitality_revenue_analysis;

-- ============================================
-- 1. OVERALL PERFORMANCE KPI
-- ============================================

SELECT
    COUNT(*) AS total_bookings,
    SUM(booking_status = 'Checked Out') AS checked_out_bookings,
    SUM(booking_status = 'Cancelled') AS cancelled_bookings,
    SUM(booking_status = 'No Show') AS no_show_bookings,
    ROUND(SUM(realized_revenue), 0) AS total_realized_revenue,
    ROUND(SUM(net_revenue), 0) AS total_net_revenue,
    ROUND(SUM(commission_amount), 0) AS total_commission,
    ROUND(AVG(adr), 0) AS average_adr,
    ROUND(AVG(rating), 2) AS average_rating
FROM fact_bookings;


-- ============================================
-- 2. OVERALL OCCUPANCY RATE
-- ============================================

SELECT
    SUM(successful_bookings) AS total_successful_bookings,
    SUM(available_rooms) AS total_available_rooms,
    ROUND(
        SUM(successful_bookings) / SUM(available_rooms) * 100,
        2
    ) AS occupancy_rate_percent
FROM fact_aggregated_bookings;


-- ============================================
-- 3. OVERALL CANCELLATION RATE
-- ============================================

SELECT
    COUNT(*) AS total_bookings,
    SUM(booking_status = 'Cancelled') AS cancelled_bookings,
    ROUND(
        SUM(booking_status = 'Cancelled') / COUNT(*) * 100,
        2
    ) AS cancellation_rate_percent
FROM fact_bookings;


-- ============================================
-- 4. OVERALL REALISATION RATE
-- ============================================

SELECT
    COUNT(*) AS total_bookings,
    SUM(booking_status = 'Checked Out') AS realized_bookings,
    ROUND(
        SUM(booking_status = 'Checked Out') / COUNT(*) * 100,
        2
    ) AS realisation_rate_percent
FROM fact_bookings;


-- ============================================
-- 5. REVENUE BY CITY
-- ============================================

SELECT
    h.city,
    COUNT(*) AS total_bookings,
    ROUND(SUM(f.realized_revenue), 0) AS realized_revenue,
    ROUND(SUM(f.net_revenue), 0) AS net_revenue,
    ROUND(AVG(f.adr), 0) AS average_adr,
    ROUND(AVG(f.rating), 2) AS average_rating
FROM fact_bookings f
JOIN dim_hotels h
    ON f.hotel_id = h.hotel_id
GROUP BY h.city
ORDER BY net_revenue DESC;


-- ============================================
-- 6. REVENUE BY HOTEL
-- ============================================

SELECT
    h.hotel_name,
    h.city,
    h.hotel_category,
    COUNT(*) AS total_bookings,
    ROUND(SUM(f.realized_revenue), 0) AS realized_revenue,
    ROUND(SUM(f.net_revenue), 0) AS net_revenue,
    ROUND(AVG(f.adr), 0) AS average_adr,
    ROUND(AVG(f.rating), 2) AS average_rating
FROM fact_bookings f
JOIN dim_hotels h
    ON f.hotel_id = h.hotel_id
GROUP BY
    h.hotel_name,
    h.city,
    h.hotel_category
ORDER BY net_revenue DESC;


-- ============================================
-- 7. REVENUE BY ROOM CLASS
-- ============================================

SELECT
    r.room_class,
    COUNT(*) AS total_bookings,
    ROUND(SUM(f.realized_revenue), 0) AS realized_revenue,
    ROUND(SUM(f.net_revenue), 0) AS net_revenue,
    ROUND(AVG(f.adr), 0) AS average_adr,
    ROUND(AVG(f.rating), 2) AS average_rating
FROM fact_bookings f
JOIN dim_rooms r
    ON f.room_id = r.room_id
GROUP BY r.room_class
ORDER BY net_revenue DESC;


-- ============================================
-- 8. REVENUE BY BOOKING PLATFORM
-- ============================================

SELECT
    f.booking_platform,
    COUNT(*) AS total_bookings,
    ROUND(SUM(f.realized_revenue), 0) AS realized_revenue,
    ROUND(SUM(f.commission_amount), 0) AS commission_amount,
    ROUND(SUM(f.net_revenue), 0) AS net_revenue,
    ROUND(
        SUM(f.commission_amount) / NULLIF(SUM(f.realized_revenue), 0) * 100,
        2
    ) AS effective_commission_rate
FROM fact_bookings f
GROUP BY f.booking_platform
ORDER BY net_revenue DESC;


-- ============================================
-- 9. MONTHLY REVENUE TREND
-- ============================================

SELECT
    d.year_month_label,
    COUNT(*) AS total_bookings,
    ROUND(SUM(f.realized_revenue), 0) AS realized_revenue,
    ROUND(SUM(f.net_revenue), 0) AS net_revenue,
    ROUND(AVG(f.adr), 0) AS average_adr,
    ROUND(AVG(f.rating), 2) AS average_rating
FROM fact_bookings f
JOIN dim_date d
    ON f.check_in_date = d.full_date
GROUP BY d.year_month_label
ORDER BY d.year_month_label;


-- ============================================
-- 10. WEEKDAY VS WEEKEND PERFORMANCE
-- ============================================

SELECT
    d.day_type,
    COUNT(*) AS total_bookings,
    ROUND(SUM(f.realized_revenue), 0) AS realized_revenue,
    ROUND(SUM(f.net_revenue), 0) AS net_revenue,
    ROUND(AVG(f.adr), 0) AS average_adr,
    ROUND(AVG(f.rating), 2) AS average_rating
FROM fact_bookings f
JOIN dim_date d
    ON f.check_in_date = d.full_date
GROUP BY d.day_type
ORDER BY net_revenue DESC;

-- ============================================
-- 11. OCCUPANCY RATE BY HOTEL
-- ============================================

SELECT
    h.hotel_name,
    h.city,
    ROUND(
        SUM(f.successful_bookings) / SUM(f.available_rooms) * 100,
        2
    ) AS occupancy_rate_percent
FROM fact_aggregated_bookings f
JOIN dim_hotels h
    ON f.hotel_id = h.hotel_id
GROUP BY
    h.hotel_name,
    h.city
ORDER BY occupancy_rate_percent DESC;


-- ============================================
-- 12. OCCUPANCY RATE BY ROOM CLASS
-- ============================================

SELECT
    r.room_class,
    ROUND(
        SUM(f.successful_bookings) / SUM(f.available_rooms) * 100,
        2
    ) AS occupancy_rate_percent
FROM fact_aggregated_bookings f
JOIN dim_rooms r
    ON f.room_id = r.room_id
GROUP BY r.room_class
ORDER BY occupancy_rate_percent DESC;


-- ============================================
-- 13. ADR BY HOTEL
-- ============================================

SELECT
    h.hotel_name,
    ROUND(AVG(f.adr), 2) AS average_adr
FROM fact_bookings f
JOIN dim_hotels h
    ON f.hotel_id = h.hotel_id
GROUP BY h.hotel_name
ORDER BY average_adr DESC;


-- ============================================
-- 14. REVPAR BY HOTEL
-- ============================================

SELECT
    h.hotel_name,
    ROUND(
        revenue.total_realized_revenue /
        inventory.total_available_rooms,
        2
    ) AS revpar
FROM dim_hotels h
JOIN (
    SELECT
        hotel_id,
        SUM(realized_revenue) AS total_realized_revenue
    FROM fact_bookings
    GROUP BY hotel_id
) revenue
    ON h.hotel_id = revenue.hotel_id
JOIN (
    SELECT
        hotel_id,
        SUM(available_rooms) AS total_available_rooms
    FROM fact_aggregated_bookings
    GROUP BY hotel_id
) inventory
    ON h.hotel_id = inventory.hotel_id
ORDER BY revpar DESC;


-- ============================================
-- 15. CANCELLATION RATE BY HOTEL
-- ============================================

SELECT
    h.hotel_name,
    COUNT(*) AS total_bookings,
    SUM(f.booking_status = 'Cancelled') AS cancelled_bookings,
    ROUND(
        SUM(f.booking_status = 'Cancelled') / COUNT(*) * 100,
        2
    ) AS cancellation_rate_percent
FROM fact_bookings f
JOIN dim_hotels h
    ON f.hotel_id = h.hotel_id
GROUP BY h.hotel_name
ORDER BY cancellation_rate_percent DESC;


-- ============================================
-- 16. CANCELLATION RATE BY PLATFORM
-- ============================================

SELECT
    booking_platform,
    COUNT(*) AS total_bookings,
    SUM(booking_status = 'Cancelled') AS cancelled_bookings,
    ROUND(
        SUM(booking_status = 'Cancelled') / COUNT(*) * 100,
        2
    ) AS cancellation_rate_percent
FROM fact_bookings
GROUP BY booking_platform
ORDER BY cancellation_rate_percent DESC;


-- ============================================
-- 17. LEAD TIME ANALYSIS
-- ============================================

SELECT
    CASE
        WHEN lead_time_days <= 7 THEN '0-7 Days'
        WHEN lead_time_days <= 30 THEN '8-30 Days'
        WHEN lead_time_days <= 90 THEN '31-90 Days'
        ELSE '90+ Days'
    END AS lead_time_group,
    COUNT(*) AS total_bookings,
    ROUND(SUM(net_revenue), 0) AS total_net_revenue,
    ROUND(AVG(adr), 2) AS average_adr
FROM fact_bookings
GROUP BY lead_time_group
ORDER BY
    CASE
        WHEN lead_time_group = '0-7 Days' THEN 1
        WHEN lead_time_group = '8-30 Days' THEN 2
        WHEN lead_time_group = '31-90 Days' THEN 3
        ELSE 4
    END;


-- ============================================
-- 18. TOP 10 HOTELS BY NET REVENUE
-- ============================================

SELECT
    h.hotel_name,
    ROUND(SUM(f.net_revenue), 0) AS net_revenue
FROM fact_bookings f
JOIN dim_hotels h
    ON f.hotel_id = h.hotel_id
GROUP BY h.hotel_name
ORDER BY net_revenue DESC
LIMIT 10;


-- ============================================
-- 19. BOTTOM 10 HOTELS BY NET REVENUE
-- ============================================

SELECT
    h.hotel_name,
    ROUND(SUM(f.net_revenue), 0) AS net_revenue
FROM fact_bookings f
JOIN dim_hotels h
    ON f.hotel_id = h.hotel_id
GROUP BY h.hotel_name
ORDER BY net_revenue
LIMIT 10;


-- ============================================
-- 20. REVENUE LOST FROM CANCELLATION
-- ============================================

SELECT
    COUNT(*) AS cancelled_bookings,
    ROUND(SUM(gross_booking_value), 0) AS lost_revenue,
    ROUND(AVG(adr), 2) AS average_adr
FROM fact_bookings
WHERE booking_status = 'Cancelled';