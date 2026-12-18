USE [hotel];

-- 1)عدد الصفوف
SELECT COUNT(*) AS total_rows
FROM [table1];

-- 2) عدد الحجوزات والملغي ونسبة الإلغاء من الحجوزات 
SELECT COUNT(*) AS total_bookings,
       COUNT(CASE WHEN is_canceled = 1 THEN 1 END) AS canceled_bookings,
       CAST(100.0 * AVG(CAST(is_canceled AS decimal(9,4))) AS decimal(5,1)) AS cancellation_rate_pct
FROM [table1];

-- 3) متوسط سعر الليلة وإجمالي الليالي المحجوزة
SELECT CAST(AVG(CAST(adr AS decimal(12,2))) AS decimal(12,2)) AS average_adr,
       SUM(stays_in_week_nights) + SUM(stays_in_weekend_nights) AS total_nights_booked
FROM [table1];

-- 4) عدد الحجوزات ونسبة الإلغاء لكل فندق City وResort
SELECT hotel,
       COUNT(*) AS total_bookings,
       CAST(100.0 * AVG(CAST(is_canceled AS decimal(9,4))) AS decimal(5,1)) AS cancellation_rate_pct
FROM [table1]
GROUP BY hotel
ORDER BY total_bookings DESC;

-- 5) عدد الحجوزات حسب شهر الوصول
SELECT arrival_date_year AS arrival_year,
       arrival_date_month AS arrival_month,
       COUNT(*) AS total_bookings
FROM [table1]
GROUP BY arrival_date_year, arrival_date_month
ORDER BY arrival_date_year,
         CHARINDEX(LEFT(arrival_date_month, 3), 'JanFebMarAprMayJunJulAugSepOctNovDec');

-- 6) أعلى 10 دول بعدد الحجوزات
SELECT TOP (10) country, COUNT(*) AS total_bookings
FROM [table1]
WHERE country IS NOT NULL AND country NOT IN ('', 'Unknown', 'NULL')
GROUP BY country
ORDER BY total_bookings DESC, country;

-- 7) عدد الحجوزات ونسبة الإلغاء لكل  عربون
SELECT deposit_type,
       COUNT(*) AS total_bookings,
       CAST(100.0 * AVG(CAST(is_canceled AS decimal(9,4))) AS decimal(5,1)) AS cancellation_rate_pct
FROM [table1]
GROUP BY deposit_type
ORDER BY total_bookings DESC;