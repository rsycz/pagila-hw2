/*
 * Compute the total revenue for each film.
 */

SELECT title, COALESCE(SUM(amount), 0.00) AS revenue
FROM film
LEFT JOIN (
    SELECT film_id, amount
    FROM inventory
    JOIN rental USING (inventory_id)
    JOIN payment USING (rental_id)
) AS revenue USING (film_id)
GROUP BY title
ORDER BY revenue DESC, title ASC;
