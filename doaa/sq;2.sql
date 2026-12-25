
SELECT 
    COALESCE(d.year::TEXT, 'الإجمالي الكلي') AS sales_year,
    COALESCE(d.month_name, 'إجمالي السنة')   AS sales_month,
    SUM(f.quantity)                         AS total_quantity,
    SUM(f.total_amount)                     AS total_sales
FROM dw.fact_sales f
JOIN dw.dim_date d ON f.date_sk = d.date_sk
GROUP BY ROLLUP (d.year, d.month, d.month_name)
HAVING GROUPING(d.month) = GROUPING(d.month_name) 
ORDER BY d.year NULLS LAST, d.month NULLS LAST;



SELECT 
    d.year              AS sales_year,
    d.quarter           AS sales_quarter,
    d.month             AS month_num,
    d.month_name        AS sales_month,
    d.day               AS sales_day,
    d.full_date         AS exact_date,
    SUM(f.quantity)     AS total_quantity,
    SUM(f.total_amount) AS total_sales
FROM dw.fact_sales f
JOIN dw.dim_date d ON f.date_sk = d.date_sk
GROUP BY d.year, d.quarter, d.month, d.month_name, d.day, d.full_date
ORDER BY d.year, d.quarter, d.month, d.day;


SELECT 
    s.store_name,
    p.category,
    SUM(f.quantity)     AS total_quantity,
    SUM(f.total_amount) AS total_sales
FROM dw.fact_sales f
JOIN dw.dim_date d    ON f.date_sk = d.date_sk
JOIN dw.dim_store s   ON f.store_sk = s.store_sk
JOIN dw.dim_product p ON f.product_sk = p.product_sk
WHERE d.year = 2024
GROUP BY s.store_name, p.category
ORDER BY total_sales DESC;

SELECT 
    d.year,
    d.month_name,
    p.product_name,
    SUM(f.quantity)     AS total_quantity,
    SUM(f.total_amount) AS total_sales
FROM dw.fact_sales f
JOIN dw.dim_date d    ON f.date_sk = d.date_sk
JOIN dw.dim_store s   ON f.store_sk = s.store_sk
JOIN dw.dim_product p ON f.product_sk = p.product_sk
WHERE s.store_sk = 1
GROUP BY d.year, d.month, d.month_name, p.product_name
ORDER BY d.year, d.month;


SELECT 
    d.year,
    d.quarter,
    c.city              AS customer_city,
    p.category          AS product_category,
    s.store_name,
    SUM(f.quantity)     AS total_quantity,
    SUM(f.total_amount) AS total_sales
FROM dw.fact_sales f
JOIN dw.dim_date d     ON f.date_sk = d.date_sk
JOIN dw.dim_customer c ON f.customer_sk = c.customer_sk
JOIN dw.dim_product p  ON f.product_sk = p.product_sk
JOIN dw.dim_store s    ON f.store_sk = s.store_sk
WHERE d.quarter IN (1, 2)               
  AND c.gender <> 'Unknown'            
  AND f.quantity >= 1                  
GROUP BY d.year, d.quarter, c.city, p.category, s.store_name
ORDER BY d.year, d.quarter, total_sales DESC;



SELECT 
    p.category AS product_category,
    SUM(CASE WHEN d.quarter = 1 THEN f.total_amount ELSE 0 END) AS q1_sales,
    SUM(CASE WHEN d.quarter = 2 THEN f.total_amount ELSE 0 END) AS q2_sales,
    SUM(CASE WHEN d.quarter = 3 THEN f.total_amount ELSE 0 END) AS q3_sales,
    SUM(CASE WHEN d.quarter = 4 THEN f.total_amount ELSE 0 END) AS q4_sales,
    SUM(f.total_amount)                                         AS total_annual_sales
FROM dw.fact_sales f
JOIN dw.dim_product p ON f.product_sk = p.product_sk
JOIN dw.dim_date d    ON f.date_sk = d.date_sk
GROUP BY p.category
ORDER BY total_annual_sales DESC;









