-- List all films with their category names. Show film title, category name, and release year
select title, release_year, name
FROM film as f
JOIN film_category as fc 
ON f.film_id = fc.film_id
join category as c 
on fc.category_id = c.category_id

-- Find all actors who acted in films rated ‘PG-13’.
Select a.actor_id,
		a.first_name,
		a.last_name
from actor as a
join film_actor as fa 
on a.actor_id = fa.actor_id 
join film AS f
on fa.film_id = f.film_id 
where f.rating = 'PG-13'

--- OR
select f.rating, a.first_name, a.last_name
from film AS f
join film_actor as fa
on f.film_id = fa.film_id
join actor as a
on fa.actor_id = a.actor_id
where f.rating = 'PG-13'

-- •	Q3: Show all customers who rented a film from the “Action” category.
select c.first_name, c.last_name, ca.name
from customer as c
join rental as r 
on c.customer_id = r.customer_id
join inventory as i 
on r.inventory_id = i.inventory_id
join film as f
on  i.film_id = f.film_id
join film_category as fc
on f.film_id = fc.film_id
join category as ca
on fc.category_id =ca.category_id
where ca.name ='Action';

-- •	Q4: For each rental, show customer name, film title, rental date, and return date.
SELECT r.rental_id, f.title, r.rental_date, r.return_date, c.last_name, c.first_name
FROM customer as c
JOIN rental as r
ON c.customer_id = r.customer_id
JOIN inventory as i
ON r.inventory_id = i.inventory_id
JOIN film as f
ON i.film_id = f.film_id
ORDER BY r.rental_date;

 -- OR
 
SELECT
	f.title AS film_title,
    r.rental_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    r.rental_date,
    r.return_date
FROM rental AS r
JOIN customer AS c
    ON r.customer_id = c.customer_id
JOIN inventory AS i
    ON r.inventory_id = i.inventory_id
JOIN film AS f
    ON i.film_id = f.film_id
ORDER BY r.rental_date;
-- •	Q5: List films that have never been rented.
SELECT f.film_id, f.title
FROM rental as r
right JOIN inventory as i
ON r.inventory_id = i.inventory_id
right JOIN film as f
ON i.film_id = f.film_id
WHERE r.rental_date IS NULL 
-- OR
SELECT DISTINCT
    f.film_id,
    f.title
FROM film AS f
LEFT JOIN inventory AS i
    ON f.film_id = i.film_id
LEFT JOIN rental AS r
    ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL
ORDER BY f.title;

-- •	Q6: Count how many films exist in each category. Sort by highest count.
SELECT ca.category_id, ca.name, COUNT(f.film_id)
FROM film as f
JOIN film_category as fc
ON f.film_id = fc.film_id
JOIN category as ca
ON fc.category_id = ca.category_id
GROUP BY ca.category_id
ORDER BY ca.category_id;

-- •	Q7: Find the top 5 customers who spent the most money (sum of payments).
SELECT p.customer_id, c.first_name, c.last_name, SUM(p.amount)
FROM customer as  c
JOIN payment as p
ON c.customer_id = p.customer_id
GROUP BY c.first_name, p.customer_id, c.last_name
ORDER BY SUM(p.amount) desc
LIMIT 5;

-- : For each store, calculate: o	total rentals o	total revenue
SELECT s.store_id, 
	COALESCE (sum(p.amount), 0)
--	COUNT(DISTINCT r.rental_id)
FROM store as s 
JOIN staff as st
ON s.store_id = st.staff_id
JOIN payment as p
ON st.staff_id = p.staff_id
GROUP BY s.store_id

-- Find categories where the average film length is greater than 120 minutes.
SELECT fc.category_id, c.name  AVG (f.length)
FROM categoy as c
JOIN ON film_category as fc
ON c.category_id = fc.category_
FROM film as f
JOIN film_category as fc 
ON f.film_id = fc.film_id
GROUP BY fc.category_id
HAVING AVG (f.length) > 120

-- OR

SELECT
    c.category_id,
    c.name AS category_name,
    AVG(f.length) AS avg_length
FROM category AS c
JOIN film_category AS fc
    ON c.category_id = fc.category_id
JOIN film AS f
    ON fc.film_id = f.film_id
GROUP BY c.category_id, c.name
HAVING AVG(f.length) > 120
ORDER BY avg_length DESC;

-- Find actors who appear in more than 20 films
 --ACTOR FIRS AND LAST --  FILM  --
SELECT a.actor_id, a.first_name, a.last_name, count (fa.film_id) 
FROM actor as a
--WHERE a.first_name IS NULL OR a.last_name is NULL
JOIN film_actor as fa
ON a.actor_id = fa.actor_id
JOIN film as f
ON fa.film_id = f.film_id
GROUP BY a.first_name, a.last_name, a.actor_id
HAVING COUNT (fa.film_id) >20
ORDER BY a.first_name, a.last_name;
---
 SELECT
    a.actor_id,
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS film_count
FROM actor AS a
JOIN film_actor AS fa
    ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(fa.film_id) > 20
ORDER BY film_count DESC;



SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id)
FROM customer AS c
JOIN payment AS P
ON c.customer_id = p.customer_id
WHERE p.amount >(SELECT AVG (p.amount) FROM payment);

WITH action_films AS (
    SELECT f.film_id,
           f.title,
           f.length,
           c.name AS category_name
    FROM film f
    JOIN film_category fc USING (film_id)
    JOIN category c USING (category_id)
    WHERE c.name = 'Action'
)
SELECT *
FROM action_films
ORDER BY length DESC;
