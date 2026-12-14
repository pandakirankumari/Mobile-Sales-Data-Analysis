CREATE TABLE mobile_sales (
    transaction_id   INT PRIMARY KEY,
    sale_day         INT,
    sale_month       INT,
    sale_year        INT,
    day_name         VARCHAR(10),
    brand            VARCHAR(20),
    units_sold       INT,
    price_per_unit   NUMERIC(10,2),
    customer_name    VARCHAR(50),
    customer_age     INT,
    city             VARCHAR(30),
    payment_method   VARCHAR(20),
    customer_ratings INT,
    mobile_model     VARCHAR(30),
    sale_date        DATE,
    revenue          NUMERIC(14,2),
    month_name       VARCHAR(15),
    quarter          VARCHAR(2),
    year_month       VARCHAR(7),
    is_weekend       BOOLEAN,
    age_group        VARCHAR(10),
    price_segment    VARCHAR(20),
    rating_category  VARCHAR(20)
);

SELECT * FROM mobile_sales;

SELECT COUNT(*) FROM mobile_sales;            
SELECT ROUND(SUM(revenue),0) FROM mobile_sales; 
SELECT * FROM mobile_sales LIMIT 5;

SELECT COUNT(*) AS total_transactions,
       SUM(units_sold) AS total_units,
       ROUND(SUM(revenue),0) AS total_revenue,
       ROUND(AVG(revenue),0) AS avg_transaction_value
FROM mobile_sales;

SELECT brand,
       SUM(units_sold) AS units,
       ROUND(SUM(revenue),0) AS revenue
FROM mobile_sales
GROUP BY brand
ORDER BY revenue DESC;

SELECT city, ROUND(SUM(revenue),0) AS revenue
FROM mobile_sales
GROUP BY city
ORDER BY revenue DESC
LIMIT 5;

SELECT payment_method,
       COUNT(*) AS transactions,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_share
FROM mobile_sales
GROUP BY payment_method
ORDER BY transactions DESC;

SELECT sale_year, quarter, ROUND(SUM(revenue),0) AS revenue
FROM mobile_sales
GROUP BY sale_year, quarter
ORDER BY sale_year, quarter;

SELECT day_name,
       COUNT(*) AS transactions,
       ROUND(SUM(revenue),0) AS revenue
FROM mobile_sales
GROUP BY day_name
ORDER BY MIN(EXTRACT(ISODOW FROM sale_date));

SELECT age_group,
       COUNT(*) AS transactions,
       ROUND(SUM(revenue),0) AS revenue,
       ROUND(AVG(customer_ratings),2) AS avg_rating
FROM mobile_sales
GROUP BY age_group
ORDER BY age_group;

SELECT brand, mobile_model,
       ROUND(AVG(customer_ratings),2) AS avg_rating,
       COUNT(*) AS transactions
FROM mobile_sales
GROUP BY brand, mobile_model
ORDER BY avg_rating DESC;

WITH monthly AS (
    SELECT year_month, SUM(revenue) AS revenue
    FROM mobile_sales
    GROUP BY year_month
)
SELECT year_month,
       ROUND(revenue,0) AS revenue,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY year_month))
             / LAG(revenue) OVER (ORDER BY year_month), 1) AS mom_growth_pct
FROM monthly
ORDER BY year_month;

WITH model_rev AS (
    SELECT brand, mobile_model, SUM(revenue) AS revenue
    FROM mobile_sales
    GROUP BY brand, mobile_model
),
ranked AS (
    SELECT *, RANK() OVER (PARTITION BY brand ORDER BY revenue DESC) AS rnk
    FROM model_rev
)
SELECT brand, mobile_model, ROUND(revenue,0) AS revenue
FROM ranked
WHERE rnk = 1
ORDER BY revenue DESC;

SELECT year_month,
       ROUND(SUM(revenue),0) AS monthly_revenue,
       ROUND(SUM(SUM(revenue)) OVER (ORDER BY year_month),0) AS running_total
FROM mobile_sales
GROUP BY year_month
ORDER BY year_month;

SELECT brand, city,
       ROUND(SUM(revenue),0) AS revenue,
       ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (PARTITION BY brand), 1) AS pct_of_brand
FROM mobile_sales
GROUP BY brand, city
ORDER BY brand, revenue DESC;