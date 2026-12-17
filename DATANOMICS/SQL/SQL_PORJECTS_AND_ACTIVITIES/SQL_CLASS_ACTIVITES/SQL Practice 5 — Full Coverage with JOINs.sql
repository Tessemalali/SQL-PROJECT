/*SQL Practice 5 — Full Coverage with JOINs */

-- 1. Show each film title and the total revenue generated from its rentals, 
	--including films with no rentals, only for films rated 'PG' or 'PG-13'. 
	--Only include films with total revenue greater than 50. 
	--Order by revenue descending and limit to 10.

SELECT  
	f.title, 
	f.rating, 
	COALESCE(SUM(p.amount), 0) AS total_rev
FROM film AS f
LEFT JOIN inventory AS i ON f.film_id = i.film_id
LEFT JOIN rental AS r ON i.inventory_id = r.inventory_id
LEFT JOIN payment AS p ON r.rental_id = p.rental_id
WHERE rating IN ('PG', 'PG-13')
GROUP BY f.title, f.rating
HAVING  COALESCE(SUM(p.amount), 0) >50
ORDER BY  COALESCE(SUM(p.amount), 0) DESC
LIMIT 10;

-- 2. Display each customer’s full name cutomer 
		--and the total number of payments made, payment  
		--including customers with zero payments, 
		--only for customers whose last name starts with 'B'. 
		--Only include customers with more than 3 payments.

SELECT 
	c.first_name || ' ' || c.last_name AS full_name, 
	--p.customer_id, 
	COUNT (p.payment_id)
FROM customer AS c
LEFT JOIN payment AS p ON c.customer_id = p.customer_id
WHERE c.last_name ILIKE 'B%'	
GROUP BY c.first_name, c.last_name, p.customer_id
HAVING Count (p.payment_id) > 3;

-- 3. Display each category name and 
	--the total number of rentals for films in that category, 
	--including categories with no rentals. 
	--Only include categories with more than 100 rentals.

SELECT 
	ca.name AS category_name, 
	COUNT(r.rental_id) AS rental_count
FROM category AS ca
LEFT JOIN film_category AS fc ON ca.category_id = fc.category_id
LEFT JOIN film AS f ON fc.film_id = f.film_id
LEFT JOIN inventory AS i ON f.film_id = i.film_id
LEFT JOIN rental AS r ON i.inventory_id = r.inventory_id
GROUP BY ca.name
HAVING COUNT(r.rental_id) > 100
ORDER BY ca.name;

-- 4. Show each staff member’s full name STAFF
	-- and the number of rentals they processed in 2005, RENTAL
	-- including staff with zero rentals. 
	-- Only include staff with more than 50 rentals.

SELECT 
	s.first_name || ' ' || s.last_name AS full_name, 
	--s.staff_id, 
	COUNT (r.rental_id)
FROM staff AS s
LEFT JOIN rental AS r
ON s.staff_id = r.staff_id
WHERE EXTRACT (year FROM r.rental_date)  = 2005
GROUP BY s.first_name, s.last_name, s.staff_id
HAVING COUNT (r.rental_id) > 50
ORDER BY s.staff_id;

-- 5.Display each 
	--customer’s full name and 
	--the total amount spent on payments between $2.00 and $8.00, 
	--including customers with no such payments. 
	--Only include customers whose total exceeds 75.
SELECT 
	ca.first_name || ' ' || ca.last_name AS full_name, 
	-- ca.customer_id,
	COALESCE(SUM(p.amount), 0) 
FROM customer AS ca
LEFT JOIN payment AS p ON ca.customer_id = p.customer_id
AND p.amount BETWEEN 2 AND 8
GROUP BY ca.first_name, ca.last_name, ca.customer_id
HAVING SUM(p.amount) > 75
ORDER BY ca.customer_id;

-- 6. Show each film rating and 
	--the total number of rentals for films 
		--longer than 100 minutes. 
	--Only include ratings with more than 200 rentals. 
	--Order by total rentals descending.
SELECT 
	f.rating,
	COUNT(r.rental_id)
FROM film AS f
LEFT JOIN inventory AS i ON f.film_id = i.film_id
JOIN rental AS r ON i.inventory_id = r.inventory_id
WHERE f.length > 100
GROUP BY f.rating
HAVING COUNT(r.rental_id) > 200
ORDER BY COUNT(r.rental_id) DESC ;

-- 7. Display each store 
	--and the average payment amount collected, 
	--including stores with no payments. 
	--Only include stores where the average payment is greater than 4.50.
SELECT 
	st.store_id,
	AVG (p.amount)
FROM store AS st
LEFT JOIN staff AS s ON st.store_id = s.store_id
LEFT JOIN payment AS p ON s.staff_id = p.staff_id
GROUP BY st.store_id
HAVING AVG (p.amount) > 4.5;

--- 8. Show each actor’s full name and 
	--the number of films they appeared in with 
	--a rental rate greater than 2.99. 
	--Include actors with no matching films, 
	--and only include actors appearing in more than 5 such films.

SELECT 
	ac.actor_id,
	ac.first_name || ' ' || ac.last_name AS full_name,
	COUNT(f.film_id) AS number_of_films
FROM actor AS ac
LEFT JOIN film_actor AS fc ON ac.actor_id = fc.actor_id
LEFT JOIN film AS f ON fc.film_id = f.film_id
	AND f.rental_rate > 2.99
GROUP BY ac.actor_id, ac.first_name, ac.last_name
HAVING COUNT(f.film_id) >5
ORDER BY COUNT(f.film_id) DESC;

-- 9. Display each customer’s city and 
-- the number of distinct customers
	--who made rentals there, 
	  --only for cities not in ('Dallas', 'Houston'). 
--Only include cities with more than 1 renting customers. 
-- Order by customer count descending.
	
SELECT 
    ci.city, 
    COUNT(DISTINCT r.customer_id)
FROM city AS ci
JOIN address AS ad ON ad.city_id = ci.city_id
JOIN customer AS c ON c.address_id = ad.address_id
JOIN rental AS r ON r.customer_id = c.customer_id
WHERE ci.city NOT IN ('Dallas', 'Houston')
GROUP BY ci.city
HAVING COUNT(DISTINCT r.customer_id) > 1
ORDER BY COUNT(DISTINCT r.customer_id) DESC;