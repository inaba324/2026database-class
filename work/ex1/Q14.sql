SELECT store.store_id, address.address, city.city
FROM store, address, city
WHERE store.address_id = address.address_id
AND address.city_id = city.city_id;