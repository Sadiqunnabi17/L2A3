-- Query 1: Booking History
-- Display all bookings, including cancelled bookings.

SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    b.event_id,
    e.title AS event_title,
    b.tickets_booked,
    b.total_price,
    b.status
FROM bookings b
INNER JOIN users u
    ON b.attendee_id = u.id
INNER JOIN events e
    ON b.event_id = e.id
ORDER BY b.id ASC;

-- Query 2: Events with No Booking History
-- Find events that have never received a booking.

SELECT
    e.id AS event_id,
    e.title,
    e.category
FROM events e
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.event_id = e.id
)
ORDER BY e.id ASC;

-- Query 3: Available Tech Events
-- Find upcoming tech events with available seats.

SELECT
    id AS event_id,
    title,
    available_seats,
    price
FROM events
WHERE category = 'tech'
  AND available_seats > 0
  AND date >= '2027-02-01 09:00:00+06'
ORDER BY date ASC;