CREATE DATABASE ealavet;
USE ealavet;

-- Show all tables
SHOW TABLES;

-- Query table with space in its name
SELECT * FROM `ecommerce shipping`;
-- Step 4: (Recommended) Rename the table so you don’t need backticks
RENAME TABLE `ecommerce shipping` TO ecommerce_shipping;
-- Step 5: Now you can query it easily
SELECT * FROM ecommerce_shipping;

-- Select products with cost greater than 200
SELECT  Cost_of_the_Product, Mode_of_Shipment FROM ecommerce_shipping WHERE Cost_of_the_Product > 200
ORDER BY Cost_of_the_Product DESC;

-- Group by shipment mode and get average cost
SELECT Mode_of_Shipment, AVG(Cost_of_the_Product) AS avg_cost FROM ecommerce_shipping GROUP BY Mode_of_Shipment
ORDER BY avg_cost DESC;

-- INNER JOIN
-- SELECT c.name, e.Mode_of_Shipment, e.Cost_of_the_Product FROM customers c INNER JOIN ecommerce_shipping e 
-- ON c.mode_of_shipment= e.MODE_OF_SHIPMENT;
-- LEFT JOIN
-- SELECT c.name, e.Mode_of_Shipment FROM customers c LEFT JOIN ecommerce_shipping e ON c.id = e.ID;
-- RIGHT JOIN
-- SELECT c.name, e.Mode_of_Shipment FROM customers c RIGHT JOIN ecommerce_shipping e ON c.id = e.ID;
-- Find products whose cost is above the overall average cost
SELECT  Cost_of_the_Product
FROM ecommerce_shipping
WHERE Cost_of_the_Product > (
    SELECT AVG(Cost_of_the_Product) FROM ecommerce_shipping
);
-- Find shipment modes that handled more than average shipments
SELECT Mode_of_Shipment
FROM ecommerce_shipping
GROUP BY Mode_of_Shipment
HAVING COUNT(*) > (
    SELECT AVG(counts) 
    FROM (
        SELECT COUNT(*) AS counts
        FROM ecommerce_shipping
        GROUP BY Mode_of_Shipment
    ) AS subquery
);
-- Total revenue from all products
SELECT SUM(Cost_of_the_Product) AS total_revenue
FROM ecommerce_shipping;

-- Average customer rating per shipment mode
SELECT Mode_of_Shipment, AVG(Customer_rating) AS avg_rating
FROM ecommerce_shipping
GROUP BY Mode_of_Shipment;
-- Create index on frequently filtered columns
CREATE INDEX idx_cost ON ecommerce_shipping (Cost_of_the_Product);
-- Index on Mode_of_Shipment with prefix length (first 20 chars)
CREATE INDEX idx_mode ON ecommerce_shipping (Mode_of_Shipment(20));

-- Index on Reached.on.Time_Y.N
CREATE INDEX idx_reached ON ecommerce_shipping (`Reached.on.Time_Y.N`);
