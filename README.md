The database design is made to organize all information about the system in a structured way. It has three main tables: Users, Vehicles, and Bookings. Each table has a primary key to uniquely identify each record and foreign keys to connect related tables.

the main feature of the projects are given below:

1.One user can have many bookings: A single customer can rent multiple vehicles at different times. This is shown by the relationship between the Users table and the Bookings table.

2.Many bookings can be for one vehicle: A vehicle can be rented multiple times by different users. This relationship connects the Bookings table to the Vehicles table.

3.Each booking links exactly one user and one vehicle: Every booking record shows which user rented which vehicle. This ensures that a booking always belongs to one user and one vehicle, so data stays organized and accurate.

This structure helps the system track who booked what, when, and for how long, making it easy to manage users, vehicles, and rentals.
