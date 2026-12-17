-- Find all movies released in 2006 and have replacement cost of $14 or less

SELECT * FROM film
WHERE release_year =2006 
	AND replacement_cost <=14 ; 

-- Get all movies with a rental rate of $2.99 and which are not longer than 60 minutes

SELECT * 
FROM film
WHERE rental_rate = 2.99 
	AND length <= 60;

-- Retrieve all movies with a length greater than 100 minutes but less than 120 minutes that are rated PG-13

SELECT * 
FROM  film
WHERE length > 100 
	AND length < 120 
	AND rating = 'PG-13';

-- Return all payment transactions that were collected in the month of February in 2007

SELECT *
FROM payment
WHERE payment_date 
	BETWEEN '2007-02-01' AND '2007-02-28';
	 
