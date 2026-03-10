/*
 * Compute the total revenue for each film.
 * The output should include a new column "rank" that shows the numerical rank
 *
 * HINT:
 * You should use the `rank` window function to complete this task.
 * Window functions are conceptually simple,
 * but have an unfortunately clunky syntax.
 * You can find examples of how to use the `rank` function at
 * <https://www.postgresqltutorial.com/postgresql-window-function/postgresql-rank-function/>.
 */

SELECT RANK() OVER (ORDER BY SUM(amount) DESC NULLS LAST), title, COALESCE(SUM(amount), 0.00) AS revenue
FROM film
LEFT JOIN (
    SELECT film_id, amount
    FROM inventory
    JOIN rental USING (inventory_id)
    JOIN payment USING (rental_id)
) AS revenue USING (film_id)
GROUP BY title
ORDER BY rank, title;
