-- 1 Show the top 10 most expensive films (by replacement cost) whose rating is in ('PG', 'PG-13'), ordered from highest to lowest cost.

SELECT title|| ' ' || rating as a, replacement_cost
FROM film
WHERE rating IN ('PG', 'PG-13')
ORDER BY replacement_cost DESC
LIMIT 10;

-- 2 Display 5 distinct film ratings from the film table, ordered alphabetically.

SELECT DISTINCT rating
FROM film
ORDER BY rating
LIMIT 5;

-- 3 Show the first 10 film titles that contain the word “love” (case-insensitive), ordered alphabetically.

SELECT *
FROM film
WHERE title ILIKE '%LOVE%'
ORDER BY title
LIMIT 10;

-- 4 Display the top 7 longest films whose rating is not in ('R', 'NC-17'), ordered from longest to shortest.

SELECT rating, length  
FROM film
WHERE rating  NOT IN ('R', 'NC-17')
order by length DESC
limit 7;

-- 5 Show 10 customers whose first name starts with 'A' and email is not null, ordered by last name.

SELECT first_name, last_name, email
FROM customer
WHERE first_name ILIKE 'a%'
	AND email IS  NOT NULL
ORDER BY last_name; 

-- 6 Display 5 distinct rental durations for films with a replacement cost between 15 and 25, ordered from lowest to highest.

SELECT DISTINCT rental_duration 
FROM  film
WHERE replacement_cost BETWEEN 15 AND 25
ORDER BY rental_duration
LIMIT 5;

-- 7 Show the 10 cheapest films (by rental rate) whose title contains the letter 's' (case-insensitive), ordered from lowest to highest.

SELECT rental_rate, title
FROM film
WHERE title ILIKE '%S%'
ORDER BY rental_rate 
LIMIT 10;

-- 8 Display 8 customers whose last name contains 'er' (case-insensitive) or whose email is null, ordered by first name.

SELECT first_name|| ' ' || last_name as name, email
FROM customer
WHERE last_name ILIKE '%ER%'
	OR email IS NULL
ORDER BY first_name 
LIMIT 8;

-- 9 Show the top 5 films with a rental duration between 4 and 6 days and rating in ('PG', 'G'), ordered by replacement cost descending.

SELECT rental_duration, rating
FROM film
WHERE rental_duration BETWEEN 4 AND 6
	AND rating IN ('PG', 'G')
ORDER BY replacement_cost DESC
LIMIT 5;

-- 10 Display 10 distinct film lengths that are not between 80 and 100 minutes, ordered from shortest to longest.

SELECT DISTINCT length
FROM film 
WHERE length not BETWEEN 80 AND 100
ORDER BY length 
LIMIT 10;