/*
  Question 1:
  'Find customers who made no purchase in the last 6 months but made at least one purchase in the 6 months prior to that.
  Tables: customers(customer_id), purchases(customer_id, purchase_date)'.
*/

-- General queries.
SELECT * FROM customers;
SELECT * FROM purchases;

-- Main query.
SELECT c.customer_id
FROM customers AS c
JOIN purchases AS p ON c.customer_id = p.customer_id
GROUP BY c.customer_id
-- Using HAVING clause to filters AGGREGATED columns.
HAVING
    -- No purchases (counter = 0) in the last 6 months. Use of CASE for logic / flow control.
    COUNT(
      CASE
        WHEN (p.purchase_date >= CURRENT_DATE - INTERVAL 6 MONTH) THEN 1
      END
    ) = 0
    -- At least one purchase (counter > 0) between 6 and 12 months ago. Use of CASE for logic / flow control.
    AND COUNT(
      CASE
        WHEN (
          p.purchase_date < CURRENT_DATE - INTERVAL 6 MONTH
          AND p.purchase_date >= CURRENT_DATE - INTERVAL 12 MONTH
        ) THEN 1
      END
    ) > 0
;
-- EOF.