USE hospitality_revenue_analysis;

-- ============================================
-- 1. CHECK TOTAL ROWS
-- ============================================

SELECT COUNT(*) AS total_fact_bookings
FROM fact_bookings;

SELECT COUNT(*) AS total_fact_aggregated
FROM fact_aggregated_bookings;


-- ============================================
-- 2. CHECK DUPLICATE BOOKING ID
-- ============================================

SELECT
    booking_id,
    COUNT(*) AS duplicate_count
FROM fact_bookings
GROUP BY booking_id
HAVING COUNT(*) > 1;


-- ============================================
-- 3. CHECK NULL VALUES
-- ============================================

SELECT
    SUM(booking_id IS NULL) AS null_booking_id,
    SUM(customer_id IS NULL) AS null_customer_id,
    SUM(booking_date IS NULL) AS null_booking_date,
    SUM(check_in_date IS NULL) AS null_check_in_date,
    SUM(check_out_date IS NULL) AS null_check_out_date,
    SUM(hotel_id IS NULL) AS null_hotel_id,
    SUM(room_id IS NULL) AS null_room_id,
    SUM(booking_platform IS NULL) AS null_booking_platform,
    SUM(booking_status IS NULL) AS null_booking_status,
    SUM(guests IS NULL) AS null_guests,
    SUM(nights IS NULL) AS null_nights,
    SUM(lead_time_days IS NULL) AS null_lead_time_days,
    SUM(adr IS NULL) AS null_adr,
    SUM(gross_booking_value IS NULL) AS null_gross_booking_value,
    SUM(realized_revenue IS NULL) AS null_realized_revenue,
    SUM(commission_amount IS NULL) AS null_commission_amount,
    SUM(net_revenue IS NULL) AS null_net_revenue,
    SUM(rating IS NULL) AS null_rating
FROM fact_bookings;


-- ============================================
-- 4. CHECK INVALID DATES
-- ============================================

SELECT *
FROM fact_bookings
WHERE check_out_date <= check_in_date;

SELECT *
FROM fact_bookings
WHERE booking_date > check_in_date;


-- ============================================
-- 5. CHECK INVALID NUMERIC VALUES
-- ============================================

SELECT *
FROM fact_bookings
WHERE guests <= 0
   OR nights <= 0
   OR lead_time_days < 0
   OR adr <= 0
   OR gross_booking_value < 0
   OR realized_revenue < 0
   OR commission_amount < 0
   OR net_revenue < 0;


-- ============================================
-- 6. CHECK INVALID RATINGS
-- ============================================

SELECT *
FROM fact_bookings
WHERE rating IS NOT NULL
  AND (rating < 1 OR rating > 5);


-- ============================================
-- 7. CHECK BOOKING STATUS VALUES
-- ============================================

SELECT DISTINCT booking_status
FROM fact_bookings;


-- ============================================
-- 8. CHECK REVENUE CONSISTENCY
-- ============================================

SELECT *
FROM fact_bookings
WHERE gross_booking_value <> adr * nights;

SELECT *
FROM fact_bookings
WHERE net_revenue <> realized_revenue - commission_amount;


-- ============================================
-- 9. CHECK CANCELLATION CONSISTENCY
-- ============================================

SELECT *
FROM fact_bookings
WHERE booking_status = 'Cancelled'
  AND realized_revenue <> 0;

SELECT *
FROM fact_bookings
WHERE booking_status = 'Cancelled'
  AND rating IS NOT NULL;


-- ============================================
-- 10. CHECK AGGREGATED BOOKING CONSISTENCY
-- ============================================

SELECT *
FROM fact_aggregated_bookings
WHERE available_rooms < 0
   OR successful_bookings < 0
   OR checked_out_bookings < 0
   OR cancelled_bookings < 0
   OR no_show_bookings < 0;

SELECT *
FROM fact_aggregated_bookings
WHERE checked_out_bookings
    + cancelled_bookings
    + no_show_bookings
    <> successful_bookings;

SELECT *
FROM fact_aggregated_bookings
WHERE successful_bookings > available_rooms;

SELECT *
FROM fact_bookings
WHERE net_revenue <> realized_revenue - commission_amount;

SELECT *
FROM fact_bookings
WHERE booking_status = 'Cancelled'
  AND realized_revenue <> 0;
  
  SELECT *
FROM fact_bookings
WHERE booking_status = 'Cancelled'
  AND rating IS NOT NULL;
  
  SELECT *
FROM fact_aggregated_bookings
WHERE available_rooms < 0
   OR successful_bookings < 0
   OR checked_out_bookings < 0
   OR cancelled_bookings < 0
   OR no_show_bookings < 0;
   
   SELECT *
FROM fact_aggregated_bookings
WHERE checked_out_bookings
    + cancelled_bookings
    + no_show_bookings
    <> successful_bookings;
    
    SELECT *
FROM fact_aggregated_bookings
WHERE successful_bookings > available_rooms;