/*
  Question 2:
  'Find the top 3 highest-selling dishes for each category.
  Table: sales(dish_id, sale_amount), products(dish_id, category)'.
*/

-- General queries.
SELECT * FROM products;
SELECT * FROM sales;

-- Main query.
SELECT ranked.category, ranked.dish_id, ranked.dish_name, ranked.total_sales
FROM (
    -- Use of SUBQUERIES.
    SELECT 
        p.category,
        p.dish_id,
        p.dish_name,
        SUM(s.sale_amount) AS total_sales,
        -- Use of ROW_NUMBER() for ranking with UNIQUE numbers while GROUPING with OVER (a window function).
        ROW_NUMBER() OVER (PARTITION BY p.category ORDER BY SUM(s.sale_amount) DESC) AS sales_ranking
    FROM products AS p
    JOIN sales AS s ON p.dish_id = s.dish_id
    GROUP BY p.category, p.dish_id, p.dish_name
) AS ranked
WHERE ranked.sales_ranking <= 3  #  Filters top-n; e.g. n = 3.
ORDER BY ranked.category, ranked.total_sales DESC
;
-- EOF.