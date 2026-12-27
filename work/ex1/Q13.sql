SELECT store.store_id, address.address
FROM store, address
WHERE store.address_id = address.address_id;