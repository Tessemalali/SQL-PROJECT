WITH monthly_rev AS 
	(SELECT EXTRACT (month FROM payment_date) AS month, sum (amount) as rev   
	FROM payment 
	--WHERE EXTRACT (year FROM payment_date) = 2006
	GROUP BY EXTRACT (month FROM payment_date))
SELECT * 
FROM monthly_rev
ORDER BY month ASC;


SELECT c.first_name || ' ' || c.last_name AS full_name, c.customer_id, i.film_id, count(r.rental_id)
FROM customer AS c
JOIN rental AS r
ON c.customer_id = r.customer_id
join inventory as i
on r.inventory_id =i.inventory_id
join film as f 
on i.film_id = f.film_id
--group by c.first_name, c.customer_id
group by c.first_name, c.customer_id, i.film_id
having count(r.rental_id)>1
order by c.customer_id



SELECT rental_id, customer_id
FROM rental
order by rental_id

