-- Occupancy among flights with boarding records; not all scheduled flights.
WITH boarded AS (
 SELECT f.aircraft_code, f.flight_id, COUNT(*) AS boarded_seats
 FROM flights f JOIN boarding_passes b ON f.flight_id=b.flight_id
 GROUP BY f.aircraft_code,f.flight_id
), capacity AS (
 SELECT aircraft_code, COUNT(*) AS seats FROM seats GROUP BY aircraft_code
)
SELECT b.aircraft_code, AVG(b.boarded_seats) AS avg_boarded,
 c.seats, AVG(b.boarded_seats)*1.0/NULLIF(c.seats,0) AS occupancy
FROM boarded b JOIN capacity c ON b.aircraft_code=c.aircraft_code
GROUP BY b.aircraft_code,c.seats;
