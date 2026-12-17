-- Display the minimum and maximum film length in the database.

SELECT MAX(length), MIN(length) 
FROM film;

-- Return the minimum and maximum film length for each rental duration

SELECT rental_duration, MAX(length), Min (length) 
FROM film
GROUP BY rental_duration
ORDER BY rental_duration;

-- Show the average length for each rating, only including ratings where the average length is between 90 and 120 minutes.

SELECT rating, AVG(length)  
FROM film
GROUP BY rating 
HAVING AVG(length) BETWEEN 90 AND 120
ORDER BY rating;

/*Show the average length for each rating, only including ratings where the average length is between 90 and 120 minutes
and excluding a rating of 'R'*/

SELECT rating, AVG(length)  
FROM film
WHERE rating != 'R'
GROUP BY rating 
HAVING AVG(length) BETWEEN 90 AND 120
ORDER BY rating;

-- Find the maximum rental duration among films that are longer than 120 minutes
SELECT MAX(rental_duration) 
FROM film
WHERE length > 120;

--Display the minimum and maximum film length for each rental duration among films that are longer than 120 minutes.

SELECT  MAX(rental_duration), MIN(rental_duration)
FROM film
WHERE length > 120
GROUP BY rental_duration
ORDER BY rental_duration;

/*Show the total number of films for each duration among films that are longer than 120 minutes, only including durations
with at least 50 films.*/

SELECT length, count(*)
FROM film
WHERE length >120
GROUP BY length
having count(*) >50;

/*(hard) Display the total payment amount for each month, only including months the total exceeds $500.
Hint: Google how to convert a data column into only month, year etc*/


SELECT EXTRACT(MONTH FROM payment_date), sum(amount)
FROM payment
GROUP BY EXTRACT(MONTH FROM payment_date) 
HAVING SUM(amount) >  500;


/* Show the total number of rentals per day per customer, filtering to include only customer-date combinations with more
than 2 rentals on the same day, only for the rentals that have been returned */

SELECT customer_id, EXTRACT(DAY FROM rental_date) AS d, count(customer_id)  
FROM rental
WHERE return_date IS NOT NULL
GROUP BY customer_id, d
HAVING COUNT (customer_id ) > 2
ORDER BY customer_id
		
	


 
