-- Write a query to find all films with a rental rate greater than $4.00 and a replacement cost less than $20.00.

SELECT * 
FROM film
WHERE rental_rate > 4 
	AND replacement_cost < 20;
-- 182 rows affected.

-- Find all customers whose last name starts with 'A' and email contains 'gmail'
SELECT * 
FROM customer
WHERE last_name ILIKE 'A%' AND email ILIKE '%gmail%';

-- Retrieve all rentals that occurred between 
-- June 1, 2005 and June 15, 2005 and that weren't returned
SELECT * 
FROM rental
WHERE rental_date  
	BETWEEN '2005-06-01' AND '2005-06-15'
	AND return_date IS NULL;

-- 0 rows affected.

-- Find all films in the categories 'Action', 'Comedy', or 'Family'.

SELECT * 
FROM category as ca
JOIN film_category as fc
ON ca.category_id = fc.category_id
JOIN film as f 
ON fc.film_id = f.film_id
WHERE ca.name IN ('Action', 'Comedy', 'Family')
ORDER BY ca.category_id;

-- 3 rows affected.

-- List all staff members who don't have a recorded return date, then use COALESCE to display 'Pending' instead of NULL
SELECT 
    staff_id, 
    COALESCE(TO_CHAR(return_date, 'YYYY-MM-DD'), 'Pending') AS PENDING
FROM rental
WHERE return_date IS NULL;

/* Find all films that are between 60 and 90 minutes long AND have a rental rate less than $3.00 OR a replacement cost
greater than $20.00.*/
SELECT * 
FROM film 
WHERE length 
	BETWEEN 60 AND 90
	AND rental_rate < 3
	OR replacement_cost > 20;

-- Find all films where replacement cost is more than twice the rental rate OR the rental duration is exactly 7 days

SELECT * 
FROM film 
WHERE (replacement_cost > (2 * rental_rate))
	OR rental_duration = 7

-- Find all films where the title contains the word 'LOVE' or 'HOPE' and length is between 90 and 120 minutes.
SELECT * 
FROM film 
WHERE length BETWEEN 90 AND 120  
	AND(title ILIKE '%LOVE%' 
	OR title ILIKE '%HOPE%')
	 
	
-- -- Find all films where the title contains the word 'LOVE' or 'HOPE' and length is between 90 and 120 minutes.
SELECT * 
FROM film 
WHERE title ILIKE '%LOVE%' 
	OR title ILIKE '%HOPE%'
	AND length BETWEEN 90 AND 120

/*Challenge question: Write a query that finds films that are either longer than 180 minutes OR have a 'PG' rating AND were
released after 2005.*/

SELECT *
FROM film
WHERE length > 180
	OR (rating ='PG'
	AND	release_year > 2005)
ORDER BY release_year;
