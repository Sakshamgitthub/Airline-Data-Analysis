CREATE DATABASE Airline;
USE Airline;
-- 1. List all columns of customers who are dissatisfied.
SELECT * FROM passenger_data WHERE Satisfaction = 'Neutral or Dissatisfied';

-- 2. Show only ID, Gender, Age, and Satisfaction of female customers aged above 25.
SELECT ID,Gender,Age,Satisfaction FROM passenger_data WHERE Gender = 'Female' AND Age>25;

-- 3. Find the average Age of all customers.
SELECT AVG(Age)AS Average_Age FROM passenger_data;

-- 4.Count the number of male and female customers.
SELECT Gender,COUNT(*) AS Total_Customers FROM passenger_data GROUP BY Gender;

-- 5. Find the average Departure Delay for each Class.
SELECT Class, AVG(departure_delay) AS Average_Delay FROM passenger_data  GROUP BY Class;

ALTER TABLE passenger_data
CHANGE ID id INT,
CHANGE Gender gender VARCHAR(20),
CHANGE Age age INT,
CHANGE `Customer Type` customer_type VARCHAR(50),
CHANGE `Type of Travel` type_of_travel VARCHAR(50),
CHANGE Class class VARCHAR(20),
CHANGE `Flight Distance` flight_distance INT,
CHANGE `Departure Delay` departure_delay INT,
CHANGE `Arrival Delay` arrival_delay INT,
CHANGE `Departure and Arrival Time Convenience` departure_arrival_time_convenience INT,
CHANGE `Ease of Online Booking` ease_of_online_booking INT,
CHANGE `Check-in Service` checkin_service INT,
CHANGE `Online Boarding` online_boarding INT,
CHANGE `Gate Location` gate_location INT,
CHANGE `On-board Service` onboard_service INT,
CHANGE `Seat Comfort` seat_comfort INT,
CHANGE `Leg Room Service` leg_room_service INT,
CHANGE Cleanliness cleanliness INT,
CHANGE `Food and Drink` food_and_drink INT,
CHANGE `In-flight Service` inflight_service INT,
CHANGE `In-flight Wifi Service` inflight_wifi_service INT,
CHANGE `In-flight Entertainment` inflight_entertainment INT,
CHANGE `Baggage Handling` baggage_handling INT,
CHANGE Satisfaction satisfaction VARCHAR(50);

SELECT * FROM passenger_data;

-- 6.Count the number of customers in each Customer Type whose average Satisfaction is ‘Neutral’.
SELECT customer_type,COUNT(customer_type) FROM passenger_data WHERE satisfaction = 'Neutral or Dissatisfied' GROUP BY customer_type;

-- 7.List top 5 customers with the highest Flight Distance.
SELECT * FROM passenger_data ORDER BY flight_distance DESC LIMIT 5;

-- 8. Show customers sorted by Arrival Delay in descending order.
SELECT * FROM passenger_data ORDER BY arrival_delay DESC;

-- 9.Find customers who are in Business Class AND Satisfaction = 'Dissatisfied'.
SELECT * FROM passenger_data WHERE class = 'Business' AND satisfaction ='Neutral or Dissatisfied';

-- 10.List all customers with Departure Delay > 30 OR Arrival Delay > 30.
SELECT * FROM passenger_data WHERE departure_delay >30 OR arrival_delay >30;

SELECT * FROM passenger_data;
-- 11.Find all customers whose Gate Location starts with '1'.
SELECT * FROM passenger_data WHERE gate_location LIKE '1%';

-- 12.Find all customers whose Type of Travel contains 'Personal'.
SELECT * FROM passenger_data WHERE type_of_travel = 'Personal';

-- 13.Calculate the total delay (Departure Delay + Arrival Delay) for each customer.
SELECT id,SUM(departure_delay+arrival_delay) AS Total_Delay FROM passenger_data GROUP BY id;

-- 14.Find customers whose Flight Distance / Age > 50.
SELECT * FROM passenger_data WHERE flight_distance/age>50;

-- 15.Find customers who traveled the maximum Flight Distance.
SELECT * FROM passenger_data ORDER BY flight_distance DESC LIMIT 1;

-- 16.Find all customers whose Satisfaction is above the average satisfaction score.
SELECT * FROM passenger_data WHERE satisfaction = 'Satisfied';

-- 17.Find the average Seat Comfort and Leg Room Service for each Class.
SELECT class, AVG(seat_comfort) AS Avg_Seat_Comfort, AVG(leg_room_service) AS Avg_Leg_Room_Service
FROM passenger_data GROUP BY class ORDER BY class;

-- 18.Count the number of customers by Class and Type of Travel.
SELECT class,type_of_travel,COUNT(id) AS Total_count FROM passenger_data GROUP BY class, type_of_travel ORDER BY class,type_of_travel;

-- 19.Find top 3 customers with highest total (On-board Service + Seat Comfort + Leg Room Service).
SELECT id, (onboard_service+seat_comfort+leg_room_service) AS Total_Score FROM passenger_data ORDER BY Total_Score DESC LIMIT 3;

-- 20.Find Class where average In-flight Wifi Service is greater than 4 and Satisfaction is ‘Satisfied’.
SELECT class, AVG(inflight_wifi_service) AS Average_Wifi FROM passenger_data WHERE satisfaction = 'Satisfied' GROUP BY class HAVING AVG(inflight_wifi_service)>4;

SELECT 1;
