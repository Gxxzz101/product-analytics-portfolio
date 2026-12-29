-- SQLite · synthetic fixtures for a fresh session
CREATE TEMP TABLE food_items (
  item_id INTEGER PRIMARY KEY, item_name TEXT NOT NULL,
  quantity_available INTEGER NOT NULL CHECK(quantity_available >= 0)
);
CREATE TEMP TABLE client_requests (
  request_id INTEGER PRIMARY KEY, item_id INTEGER NOT NULL,
  requested_quantity INTEGER NOT NULL CHECK(requested_quantity > 0), pickup_date TEXT
);
INSERT INTO food_items VALUES (1,'燕麦',5),(2,'豆奶',4),(3,'面包',1),(4,'大米',0);
INSERT INTO client_requests VALUES (1,2,2,'2027-03-02'),(2,1,3,'2027-03-03');

SELECT f.item_name, r.requested_quantity, r.pickup_date
FROM client_requests r JOIN food_items f ON r.item_id = f.item_id
ORDER BY r.request_id DESC LIMIT 5;

SELECT COUNT(CASE WHEN quantity_available BETWEEN 1 AND 4 THEN 1 END) AS low_stock,
       COUNT(CASE WHEN quantity_available = 0 THEN 1 END) AS out_of_stock
FROM food_items;

SELECT item_name, quantity_available FROM food_items
WHERE quantity_available < 5 ORDER BY quantity_available;
