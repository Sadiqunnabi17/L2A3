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

-- Query 4: Ticket Sales and Revenue
-- Calculate confirmed bookings, tickets sold, and revenue
-- for events with more than two confirmed bookings.

SELECT
    e.id AS event_id,
    e.title,
    COUNT(*) AS confirmed_bookings,
    SUM(b.tickets_booked) AS tickets_sold,
    SUM(b.total_price) AS revenue
FROM events e
INNER JOIN bookings b
    ON e.id = b.event_id
WHERE b.status = 'confirmed'
GROUP BY e.id, e.title
HAVING COUNT(*) > 2
ORDER BY revenue DESC, e.id ASC;