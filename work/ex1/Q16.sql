SELECT category.name, COUNT(rental.rental_id), SUM(payment.amount)
FROM category, film_category, inventory, rental, payment
WHERE category.category_id = film_category.category_id
  AND film_category.film_id = inventory.film_id
  AND inventory.inventory_id = rental.inventory_id
  AND rental.rental_id = payment.rental_id
GROUP BY category.name;