-- query1

 SELECT 
    b.booking_id,

    u.name AS customer_name,

    v.vehicles_name AS vehicle_name,

    b.start_date,

    b.end_date,

    b.booking_status
    
             FROM bookings b
  INNER  JOIN users u 
              ON b.user_id = u.user_id
INNER  JOIN vehicles v 
             ON b.vehicle_id = v.vehicles_id;



--query 2

SELECT 
    v.vehicles_id,

    v.vehicles_name,

    v.vehicle_type,

    v.vehicles_model,

    v.registration_number,

    v.rental_price_per_day,

    v.availability_status
     FROM vehicles v
WHERE NOT EXISTS (
    SELECT 1 FROM bookings b

    WHERE b.vehicle_id = v.vehicles_id
);

--query3
SELECT 
    vehicles_id,

    vehicles_name,

    vehicle_type,

     vehicles_model,

    registration_number,

    rental_price_per_day,

    availability_status
FROM vehicles
WHERE availability_status = 'available' AND vehicle_type = 'car';


  --query 4
SELECT 
    v.vehicles_name,

    COUNT(b.booking_id) AS total_bookings

FROM vehicles v

JOIN bookings b

    ON v.vehicles_id = b.vehicle_id

GROUP BY v.vehicles_id, v.vehicles_name HAVING COUNT(b.booking_id) > 2;