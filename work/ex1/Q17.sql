SELECT category.name, AVG(DATE_PART('day', rental.return_date - rental.rental_date))
FROM category, film_category, inventory, rental
WHERE category.category_id = film_category.category_id
  AND film_category.film_id = inventory.film_id
  AND inventory.inventory_id = rental.inventory_id
  AND rental.return_date IS NOT NULL
GROUP BY category.name;