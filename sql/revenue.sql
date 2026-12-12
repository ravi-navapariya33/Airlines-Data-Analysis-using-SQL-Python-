SELECT f.aircraft_code, COUNT(*) AS ticket_segments, SUM(t.amount) AS revenue,
 AVG(t.amount) AS avg_segment_fare
FROM ticket_flights t JOIN flights f ON t.flight_id=f.flight_id
GROUP BY f.aircraft_code;
