SELECT * FROM bookings;
SELECT * FROM guests;
SELECT * FROM hotels;
SELECT * FROM payments;
SELECT * FROM reviews;
SELECT * FROM rooms;

--UNDERSTAND THE QUESTION
--UNDERSTAND THE TABLE YOU NEED
--UNDERSTNAD THE COLUMNS YOU NEED
--UNDERSTAND THE FUNCTIONS, CLAUSES, OPERATORS THAT YOU NEED


--QUESTION 1 -- The Revenue Manager is preparing the pricing review but has never seen our premium rooms. 
-- What are the 10 most expensive rooms we sell, and which hotels do they belong to?

SELECT 
	hotel_id,
	room_type,
	price_per_night
FROM 
	rooms
ORDER by 
	price_per_night DESC
LIMIT 10;

--------

SELECT 
	hotel_id,
	room_type, 
	price_per_night,
RANK() OVER (ORDER BY price_per_night DESC) AS price_rank
FROM rooms;

---------

SELECT
	hotel_id,
	room_type,
	price_per_night,
DENSE_RANK() OVER (ORDER BY price_per_night DESC) AS price_rank_dense
FROM rooms;

---------

SELECT 
	hotel_id,
	room_type,
	price_per_night,
DENSE_RANK() OVER (PARTITION BY room_type ORDER BY price_per_night DESC) AS price_rank_room_type
FROM rooms;


-- QUESTION 2 -- Marketing is designing a weekend package for guests who want comfort without paying top rates.
-- Which rooms are priced between 80,000 and 150,000 per night?

SELECT room_type, price_per_night
FROM rooms
WHERE price_per_night BETWEEN 80000 AND 150000
ORDER BY price_per_night DESC;


-- Corporate clients want hotels rated 4 stars or higher in our two biggest business cities.
-- Which hotels in Lagos or Abuja are rated 4 stars or higher?”

SELECT
	hotel_name,
	city,
	star_rating,
CASE 
	WHEN star_rating >= 4 THEN 'recommended_for_corporate_clients'
	ELSE 'not_recommended_for_corporate'
	END AS corporate_suitability
FROM hotels
WHERE city IN ('Lagos' , 'Abuja')
AND star_rating >= 4;

--------

SELECT 
	  hotel_name,
	  city,
	  star_rating,
CASE
	WHEN star_rating >= 5 THEN 'Luxury'
	WHEN star_rating =4 THEN 'premium'
	WHEN star_rating =3 THEN 'economy'
	WHEN star_rating <=2 THEN 'budget'
	ELSE 'not_rated'
END AS corporate_rating
FROM hotels;

--------

-- The Regional Director is opening a board presentation but nobody can say how many hotels we run.
-- How many hotels do we operate, and which cities do they cover?

SELECT
	  city,
COUNT (hotel_id) AS hotel_count
FROM hotels
GROUP BY city
ORDER BY COUNT (hotel_id) DESC;

--------

-- Marketing is deciding where to spend next year’s budget and wants channels that bring real volume.
-- Which booking channels bring in more than 700 bookings?

SELECT 
	  booking_channel,
COUNT (booking_id) AS booking_count
FROM bookings
GROUP by booking_channel
HAVING (COUNT (booking_id)) > 700;

----------

-- The Finance Director is putting together the year end report and needs the headline numbers for completed stays only. 
-- What is the total room revenue from completed bookings, and what are the average rate and stay lengths?

SELECT
	 ROUND (AVG (nightly_rate),2) AS average_rate,
	 ROUND (AVG (check_out - check_in),2) AS length_of_stay,
	 SUM ((check_out - check_in) * nightly_rate) AS total_revenue
FROM bookings
WHERE status = 'Completed';


---------

-- The General Manager says December feels busier than any other month, but nobody has the monthly
-- numbers. “How many bookings check in each month of 2025?”

SELECT
to_char(check_in, 'month') AS MOY,
COUNT(check_in) AS total_check_in
FROM bookings
GROUP BY check_in;

---------

-- Marketing wants to know whether guests from different channels plan trips early or book at the last minute.
-- “On average, how many days before check in is a booking made, by booking channel?”

SELECT
booking_channel,
ROUND(AVG(check_in-booking_date),2) AS average_check_in
FROM bookings
GROUP BY booking_channel;


SELECT
    booking_channel,
    COUNT(*) AS total_bookings,
    ROUND(AVG(check_in - booking_date), 2) AS avg_lead_time_days
FROM bookings
WHERE check_in >= booking_date
GROUP BY booking_channel
ORDER BY avg_lead_time_days DESC;

-----------
-- The maintenance team is planning renovations and wants to start with the oldest buildings. 
-- “How old is each hotel as of 31 December 2025, in years?”

SELECT
    hotel_name,
    opened_date,
   ('2025-12-31' - opened_date) / 365 AS hotel_age_years
FROM hotels
ORDER BY hotel_age_years DESC;

------------

SELECT
    hotel_name,
    opened_date,
    ROUND(('2025-12-31' - opened_date) / 365.25, 1) AS hotel_age_years
FROM hotels
ORDER BY hotel_age_years DESC;

-------

SELECT
    r.room_id,
    h.hotel_name,
    h.city,
    r.room_type,
    r.price_per_night
FROM rooms AS r
INNER JOIN hotels AS h
    ON r.hotel_id = h.hotel_id
ORDER BY r.price_per_night DESC
LIMIT 10;

-------------
--Marketing paid for sign ups but suspects many guests registered and never made a booking. 
-- “Who are the guests that signed up but never booked?”

SELECT
    g.guest_id,
    g.full_name,
    g.home_city,
    g.signup_date,
    g.acquisition_channel
FROM guests AS g
LEFT JOIN bookings AS b
    ON g.guest_id = b.guest_id
WHERE b.guest_id IS NULL
ORDER BY g.signup_date;

------------
SELECT *
FROM rooms;

-- The Revenue Manager suspects some rooms never sell at all and wants a list before changing any prices.
-- “Which rooms have never been booked? 
-- Try Right Join

SELECT
    r.room_id,
    r.hotel_id,
    r.room_number,
    r.room_type,
    r.price_per_night
FROM bookings AS b
RIGHT JOIN rooms AS r
    ON b.room_id = r.room_id
WHERE b.room_id IS NULL
ORDER BY r.hotel_id, r.room_number;

-------
-- Left Join now

SELECT
    r.room_id,
    h.hotel_name,
    r.room_number,
    r.room_type,
    r.price_per_night
FROM rooms AS r
LEFT JOIN bookings AS b
    ON r.room_id = b.room_id
INNER JOIN hotels AS h
    ON r.hotel_id = h.hotel_id
WHERE b.room_id IS NULL
ORDER BY h.hotel_name, r.room_number;

------------
-- Finance is closing the year's books and suspects some bookings were never paid for, and some payments belong to no booking. 
-- “How many bookings have no payment on record, and how many payments match nobooking?”

SELECT p.payment_status, p.payment_date, b.booking_id, b.status, b.booking_channel,
CASE
    WHEN p.payment_status IS NULL THEN 'Booking - no payment'
    WHEN b.booking_id IS NULL THEN 'Payment - no booking'
    END AS issue
FROM payments AS p
FULL OUTER JOIN bookings AS b
ON p.booking_id=b.booking_id
WHERE p.payment_status IS NULL
OR b.booking_id IS NULL;

-------------

SELECT p.payment_status, p.payment_date, b.booking_id, b.status, b.booking_channel,
CASE
    WHEN p.payment_status IS NULL THEN 'Booking - no payment'
    WHEN b.booking_id IS NULL THEN 'Payment - no booking'
    END AS issue,
	(PARTITION BY booking_channel)
FROM payments AS p
FULL OUTER JOIN bookings AS b
ON p.booking_id=b.booking_id
WHERE p.payment_status IS NULL
OR b.booking_id IS NULL;

--------

SELECT
    p.payment_status,
    p.payment_date,
    b.booking_id,
    b.status,
    b.booking_channel,
    CASE
        WHEN p.booking_id IS NULL THEN 'Booking - no payment'
        WHEN b.booking_id IS NULL THEN 'Payment - no booking'
    END AS issue
FROM payments AS p
FULL OUTER JOIN bookings AS b
    ON p.booking_id = b.booking_id
WHERE p.booking_id IS NULL
   OR b.booking_id IS NULL
ORDER BY issue, b.booking_channel;

------- 










	










