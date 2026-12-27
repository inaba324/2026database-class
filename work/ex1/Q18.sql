SELECT country.country, COUNT(DISTINCT customer.customer_id), SUM(payment.amount)
FROM country, city, address, customer, payment
WHERE country.country_id = city.country_id
  AND city.city_id = address.city_id
  AND address.address_id = customer.address_id
  AND customer.customer_id = payment.customer_id
GROUP BY country.country;