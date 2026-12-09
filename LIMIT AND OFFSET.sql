SELECT COUNT(*) AS Total_number FROM orders;

SELECT *FROM orders o LIMIT 10;

select order_purchase_timestamp 
FROM(select order_purchase_timestamp 
FROM orders o 
ORDER BY order_purchase_timestamp ASC 
LIMIT 1)
UNION
select order_purchase_timestamp 
FROM(select order_purchase_timestamp 
FROM orders o 
ORDER BY order_purchase_timestamp DESC 
LIMIT 1);

-- One of the two methods

select order_purchase_timestamp 
FROM(select order_purchase_timestamp 
FROM orders o 
ORDER BY order_purchase_timestamp ASC 
LIMIT 1)
UNION
select order_purchase_timestamp 
FROM(select order_purchase_timestamp 
FROM orders o 
ORDER BY order_purchase_timestamp ASC 
LIMIT 1 OFFSET 99440);


WITH NumberedRows AS (
    SELECT *, ROW_NUMBER() OVER (ORDER BY created_at) AS row_num
    FROM users
)
SELECT * FROM NumberedRows
WHERE row_num = 3;


