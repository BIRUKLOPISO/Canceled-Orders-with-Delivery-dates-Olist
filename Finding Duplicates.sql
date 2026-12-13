-- Duplicates: Are there any duplicate order_ids in orders, or duplicate customer_ids in customers?

-- Checking duplicate order_ids in orders.

SELECT 
CASE 
	WHEN COUNT(*) = COUNT(DISTINCT o.order_id) THEN 'No Duplicate'
	ELSE "Duplicate Found"
END As check_for_Duplicates
FROM orders o;

-- Checking duplicate customer_ids in customers.

SELECT 
CASE 
	WHEN COUNT(*) = COUNT(DISTINCT c.customer_id) THEN 'No Duplicate'
	ELSE "Duplicate Found"
END As check_for_Duplicates
FROM customers c;