--Practice Questions: GROUP BY & HAVING Clauses

-- 1 Display the minimum and maximum film length in the database.

SELECT  MIN(length), MAX(length)
FROM film

--2 Return the minimum and maximum film length for each rental duration.

SELECT rental_duration, MIN(length), MAX(length)
FROM film
GROUP by rental_duration

-- 3 Show the average length for each rating, only including ratings where the average length is between 90 and 120 minutes.

SELECT rating, ROUND (AVG(length), 2) AS avg_length
FROM film
GROUP BY rating
HAVING AVG(length) BETWEEN 90 and 120
ORDER BY rating ;

/*4 Show the average length for each rating, only including ratings where the average length is between 90 and 120 minutes
and excluding a rating of 'R'*/

SELECT rating, ROUND (AVG(length), 2) AS avg_length
FROM film
GROUP BY rating
HAVING AVG(length) BETWEEN 90 and 120
	AND rating != 'R'
ORDER BY rating ;

--5 Find the maximum rental duration among films that are longer than 120 minutes.

SELECT length,  MAX(rental_duration)
FROM film
GROUP BY length
HAVING length > 120
ORDER BY MAX(rental_duration) DESC;

--6 Display the minimum and maximum film length for each rental duration among films that are longer than 120 minutes.

SELECT min(length), max(length), rental_duration
FROM film
WHERE length > 120
GROUP BY rental_duration
order by rental_duration;

-- or 
SELECT 
	distinct (MIN(length),
	MAX(length),
	length,
	rental_duration)
FROM film
GROUP BY rental_duration, length
HAVING length > 120;

/*7 Show the total number of films for each duration among films that are longer than 120 minutes, only including durations
with at least 50 films.*/

SELECT rental_duration, COUNT(*)
FROM film
WHERE length > 120
GROUP BY  rental_duration 
HAVING COUNT (*) >= 50

/* 8 (hard) Display the total payment amount for each month, only including months the total exceeds $500.
Hint: Google how to convert a data column into only month, year etc*/

SELECT 
    SUM(amount),
	EXTRACT(month FROM payment_date) AS month_number,
    EXTRACT(year FROM payment_date) AS year_number
 FROM payment
 GROUP BY month_number, year_number
 HAVING SUM(amount) > 500
 ORDER BY month_number ;

 /*Bonus: Show the total number of rentals per day per customer, filtering to include only customer-date combinations with more
than 2 rentals on the same day, only for the rentals that have been returned */

SELECT count(rental_id), customer_id, date(rental_date)
FROM rental
WHERE return_date IS NOT NULL
GROUP BY customer_id, date(rental_date)
HAVING COUNT (rental_id) > 2;
