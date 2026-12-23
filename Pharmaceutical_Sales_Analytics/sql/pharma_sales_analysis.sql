-- Q1. Which regions generate the highest pharmaceutical sales revenue?
SELECT
    region,
    ROUND(SUM(net_sales_inr::NUMERIC), 2) AS total_revenue
FROM pharma_sales_stage
GROUP BY region
ORDER BY total_revenue DESC;

-- Q2. Which 5 medicines have the highest sales volume?
SELECT
    product_name,
    SUM(quantity_units::NUMERIC) AS total_units_sold
FROM pharma_sales_stage
GROUP BY product_name
ORDER BY total_units_sold DESC
LIMIT 5;

-- Q3. Which customer types have the highest average purchase value?
SELECT
    customer_type,
    ROUND(AVG(net_sales_inr::NUMERIC), 2) AS avg_purchase
FROM pharma_sales_stage
WHERE net_sales_inr <> ''
GROUP BY customer_type
ORDER BY avg_purchase DESC;

-- Q4. Which customers have outstanding payments above ₹10,000?

SELECT
    customer_id,
    customer_name,
    SUM(outstanding_amount_inr::NUMERIC) AS outstanding
FROM pharma_sales_stage
WHERE outstanding_amount_inr <> ''
GROUP BY customer_id, customer_name
HAVING SUM(outstanding_amount_inr::NUMERIC) > 10000
ORDER BY outstanding DESC;

-- Q5. Which sales representatives generate the highest revenue?
SELECT
    sales_representative,
    COUNT(*) AS total_transactions,
    ROUND(SUM(net_sales_inr::NUMERIC), 2) AS total_revenue
FROM pharma_sales_stage
WHERE net_sales_inr <> ''
GROUP BY sales_representative
ORDER BY total_revenue DESC;

-- Q6. Which order statuses have the highest number of transactions and revenue?
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(SUM(net_sales_inr::NUMERIC), 2) AS total_revenue
FROM pharma_sales_stage
WHERE net_sales_inr <> ''
GROUP BY order_status
ORDER BY total_orders DESC;

-- Q7. Which regions generate the highest revenue?
WITH region_sales AS (
    SELECT region,
           SUM(net_sales_inr::NUMERIC) AS revenue
    FROM pharma_sales_stage
    GROUP BY region
)
SELECT *
FROM region_sales
ORDER BY revenue DESC;

-- Q8. Which are the top 10 highest-value sales transactions?
SELECT
    transaction_id,
    product_name,
    net_sales_inr,
    RANK() OVER(
        ORDER BY net_sales_inr::NUMERIC DESC
    ) AS sales_rank
FROM pharma_sales_stage
WHERE net_sales_inr <> ''
ORDER BY sales_rank
LIMIT 10;

-- Q9. Which medicines have a selling price higher than the average medicine price?
SELECT DISTINCT
    product_name,
    unit_price_inr
FROM pharma_sales_stage
WHERE unit_price_inr::NUMERIC >
(
    SELECT AVG(unit_price_inr::NUMERIC)
    FROM pharma_sales_stage
    WHERE unit_price_inr <> ''
);