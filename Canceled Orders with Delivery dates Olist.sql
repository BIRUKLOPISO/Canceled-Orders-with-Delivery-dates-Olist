/*
1. Your customer_id check passed. But does that mean each person ordered only once? 
Look at the columns in customers and test the one that really identifies a person.

2. Can an order be canceled and still have a delivery date? Write a query to find out.

3.Is freight_value = 0 really an error, or could there be a business reason? 
And is price <= 0 the same kind of problem?

*/


SELECT  COUNT(o.order_estimated_delivery_date) AS canceled_but_date_exists
FROM orders o
WHERE o.order_status IS 'canceled';

-- This shows that the order can be canceled and still the delivery date remains there.