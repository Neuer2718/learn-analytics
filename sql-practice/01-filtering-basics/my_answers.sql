-- =====================================================================
--  SQL PRACTICE: EXERCISES (type these yourself!)
--  Database: run 01_setup.sql first. Tables: products, shipments.
--  Tip: put your cursor on one query and press Ctrl+Enter to run just it.
--  "Expect N rows" lets you self-check without peeking at answers.
-- =====================================================================

-- ---------------- SQL SELECT ----------------
-- Q1. Show every column of every product.  [Expect 18 rows]

SELECT *
FROM products;

-- Q2. Show only product_name and unit_price for all products.  [Expect 18 rows]

SELECT product_name, unit_price
FROM products;

-- Q3. Show customer, carrier, and freight_cost for all shipments.  [Expect 40 rows]

SELECT customer, carrier, freight_cost
FROM shipments;

-- Q4. List each distinct carrier used (no repeats).  [Expect 5 rows]

SELECT DISTINCT carrier
FROM shipments;

-- Q5. Show product_name and the profit per unit (unit_price - unit_cost). Name that column unit_profit.  [Expect 18 rows]

SELECT product_name, unit_price - unit_cost AS unit_profit
FROM products;

-- ---------------- SQL WHERE ----------------
-- Q6. Find all shipments from the 'Milwaukee' warehouse.  [Expect 10 rows]

SELECT *
FROM shipments
WHERE warehouse = 'Milwaukee';

-- Q7. Find products with a unit_price over $20.  [Expect 6 rows]

SELECT *
FROM products
WHERE unit_price > 20;


-- Q8. Find products that are completely out of stock (units_in_stock = 0).  [Expect 3 rows]

SELECT *
FROM products
WHERE units_in_stock = 0; 

-- Q9. Find shipments with a quantity of 50 or more.  [Expect 8 rows]

SELECT *
FROM shipments
WHERE quantity >= 50;

-- Q10. Find shipments that have NOT been delivered yet (delivered_date is empty). Hint: = NULL doesn't work.  [Expect 12 rows]

SELECT *
FROM shipments
WHERE delivered_date IS NULL;

-- ---------------- AND, OR, NOT ----------------
-- Q11. Shipments from Carol Stream that went by UPS.  [Expect 9 rows]

SELECT *
FROM shipments
WHERE warehouse = 'Carol Stream'
	AND carrier = 'UPS';

-- Q12. Shipments whose status is 'Delayed' OR 'Cancelled' (use OR, not IN, for now).  [Expect 7 rows]

SELECT *
FROM shipments
WHERE status = 'Delayed' OR status = 'Cancelled';

-- Q13. Products that are NOT discontinued and are at or below their reorder_level (these need reordering!).  [Expect 6 rows]

SELECT *
FROM products
WHERE NOT discontinued = 1
	AND units_in_stock <= reorder_level;

-- Q14. Shipments to IL with quantity over 20, sent by UPS or FedEx. Watch your parentheses!  [Expect 3 rows]

SELECT *
FROM shipments
WHERE state = 'IL' 
	AND quantity > 20
	AND (carrier = 'UPS' OR carrier = 'FedEx');

-- Q15. Shipments that are NOT from the Carol Stream warehouse.  [Expect 20 rows]

SELECT *
FROM shipments
WHERE NOT warehouse = 'Carol Stream';

-- ---------------- SQL BETWEEN ----------------
-- Q16. Products with unit_price between $10 and $25.  [Expect 8 rows]

SELECT *
FROM products
WHERE unit_price BETWEEN 10 AND 25;

-- Q17. Shipments ordered in October 2026 (order_date between '2026-10-01' and '2026-10-31').  [Expect 13 rows]

SELECT * 
FROM shipments
WHERE order_date BETWEEN '2026-10-01' AND '2026-10-31';

-- Q18. Shipments whose freight_cost is NOT between $10 and $100.  [Expect 14 rows]

SELECT *
FROM shipments
WHERE freight_cost NOT BETWEEN 10 AND 100;

-- Q19. Shipments with quantity between 10 and 20 that were delivered.  [Expect 12 rows]

SELECT *
FROM shipments
WHERE quantity BETWEEN 10 AND 20
	AND status = 'Delivered';

-- ---------------- SQL IN ----------------
-- Q20. Shipments going to WI, MN, or IA.  [Expect 10 rows]

SELECT *
FROM shipments
WHERE state IN ('WI', 'MN', 'IA');

-- Q21. Products in the 'Writing' or 'Paper' categories.  [Expect 7 rows]

SELECT *
FROM products
WHERE category IN ('Writing', 'Paper');

-- Q22. Shipments whose status is NOT 'Delivered' or 'Cancelled' (i.e., still open).  [Expect 8 rows]

SELECT *
FROM shipments
WHERE status NOT IN ('Delivered', 'Cancelled');

-- Q23. Shipments of product_id 1, 10, or 12 sent by XPO or Estes.  [Expect 7 rows]

SELECT *
FROM shipments
WHERE product_id IN (1, 10, 12)
	AND carrier IN ('XPO', 'Estes');

-- ---------------- SQL LIKE ----------------
-- Q24. Products whose name starts with 'Paper'.  [Expect 2 rows]

SELECT *
FROM products
WHERE product_name LIKE 'Paper%';

-- Q25. Products whose name contains 'Pens'.  [Expect 2 rows]

SELECT *
FROM products
WHERE product_name LIKE '%Pens%';

-- Q26. Customers whose name ends with 'Dental' (show customer and order_date).  [Expect 4 rows]

SELECT customer, order_date
FROM shipments
WHERE customer LIKE '%Dental';

-- Q27. Products sold in packs, i.e. the name contains 'pk)'.  [Expect 7 rows]

SELECT *
FROM products
WHERE product_name LIKE '%pk)';

-- Q28. Brands with exactly 3 characters (use underscores _).  [Expect 1 row]

SELECT DISTINCT brand
FROM products
WHERE brand LIKE '___';

-- Q29. Shipments to customers whose name does NOT contain 'School' or 'Library' (two NOT LIKEs).  [Expect 34 rows]

SELECT *
FROM shipments
WHERE customer NOT LIKE '%School%' AND customer NOT LIKE '%Library%';

-- ---------------- FILTERING REVIEW ----------------
-- Q30. Active (not discontinued) Technology or Janitorial products priced under $30.  [Expect 3 rows]

SELECT *
FROM products
WHERE discontinued = 0
	AND unit_price < 30
	AND category IN ('Technology', 'Janitorial');

-- Q31. November 2026 orders from the Indianapolis or Milwaukee warehouses that are not Delivered.  [Expect 6 rows]

SELECT * 
FROM shipments
WHERE order_date BETWEEN '2026-11-01' AND '2026-11-30'
	AND warehouse IN ('Indianapolis', 'Milwaukee')
	AND status <> 'Delivered';

-- Q32. Shipments to any customer with 'Dental' in the name that cost more than $20 in freight.  [Expect 3 rows]

SELECT *
FROM shipments
WHERE customer LIKE '%Dental%'
	AND freight_cost > 20;

-- Q33. Shipped (ship_date not NULL) orders where the warehouse took 2+ days to ship. Compare dates: ship_date >= DATE(order_date, '+2 days')  (SQLite syntax).  [Expect 11 rows]

SELECT *
FROM shipments
WHERE ship_date IS NOT NULL
	AND ship_date >= DATE(order_date, '+2 days');

-- ---------------- SQL ORDER BY ----------------
-- Q34. All products sorted by unit_price, cheapest first.  [Expect 18 rows]

SELECT *
FROM products
ORDER BY unit_price ASC;

-- Q35. All shipments sorted by freight_cost, most expensive first.  [Expect 40 rows]

SELECT * 
FROM shipments
ORDER BY freight_cost DESC;

-- Q36. Products sorted by category A-Z, then by unit_price high-to-low within each category.  [Expect 18 rows]

SELECT *
FROM products
ORDER BY category ASC, unit_price DESC;

-- Q37. The 5 largest shipments by quantity (use LIMIT).  [Expect 5 rows]

SELECT *
FROM shipments
ORDER BY quantity DESC
LIMIT 5;

-- Q38. Delivered shipments to IL, showing customer, delivered_date, freight_cost, newest delivery first.  [Expect 15 rows]

SELECT customer, delivered_date, freight_cost
FROM shipments
WHERE state = 'IL'
	AND delivered_date IS NOT NULL
ORDER BY delivered_date DESC;

-- Q39. BOSS: Products that need reordering (active, stock <= reorder_level). Show product_name, units_in_stock, reorder_level, and a column shortfall = reorder_level - units_in_stock. Biggest shortfall first.  [Expect 6 rows]

SELECT product_name, units_in_stock, reorder_level, reorder_level - units_in_stock AS shortfall
FROM products
WHERE discontinued = 0
	AND units_in_stock <= reorder_level
ORDER BY shortfall DESC;

-- ---------------- NOTES ----------------
-- * Text goes in 'single quotes'. Numbers don't.
-- * NULL means "unknown/empty": use IS NULL / IS NOT NULL, never = NULL.
-- * AND is evaluated before OR, so wrap OR conditions in ( ).
-- * In SQLite, LIKE ignores upper/lowercase. In PostgreSQL it doesn't (use ILIKE there).
-- * Dates are stored as 'YYYY-MM-DD', so BETWEEN and < > work on them.