/*
 * Compute the total revenue for each film.
 * The output should include another new column "revenue percent" that shows the percent of total revenue that comes from the current film and all previous films.
 * That is, the "revenue percent" column is 100*"total revenue"/sum(revenue)
 *
 * HINT:
 * The `to_char` function can be used to achieve the correct formatting of your percentage.
 * See: <https://www.postgresql.org/docs/current/functions-formatting.html#FUNCTIONS-FORMATTING-EXAMPLES-TABLE>
 */

SELECT rank, title, revenue, SUM(revenue) OVER (ORDER BY rank) AS "total revenue",
    to_char(100 * SUM(revenue) OVER (ORDER BY rank) / SUM(revenue) OVER (), 'FM900.00') AS "percent revenue"
FROM (
    SELECT RANK() OVER (ORDER BY SUM(amount) DESC NULLS LAST), title, COALESCE(SUM(amount), 0.00) AS revenue
    FROM film
    LEFT JOIN (
        SELECT film_id, amount
        FROM inventory
        JOIN rental USING (inventory_id)
        JOIN payment USING (rental_id)
    ) AS revenue USING (film_id)
    GROUP BY title
) AS subquery
ORDER BY rank, title;
