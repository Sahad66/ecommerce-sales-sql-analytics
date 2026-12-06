CREATE OR REPLACE VIEW
analytics.vw_customer_purchase_base AS

SELECT
    customer_id,
    invoice_no,

    MIN(invoice_date) AS purchase_date,

    SUM(line_amount) AS purchase_amount,

    COUNT(*) AS product_line_count,

    SUM(quantity) AS total_quantity

FROM analytics.vw_transaction_classification

WHERE transaction_type = 'SALE'
  AND customer_id IS NOT NULL
  AND invoice_no IS NOT NULL
  AND invoice_date IS NOT NULL

GROUP BY
    customer_id,
    invoice_no;


-- validation query

SELECT
    COUNT(*) AS total_purchase_invoices,

    COUNT(DISTINCT customer_id)
        AS unique_customers,

    ROUND(
        SUM(purchase_amount),
        2
    ) AS customer_gross_sales

FROM analytics.vw_customer_purchase_base;




--Customer Purchase Frequency Analysis


WITH customer_summary AS (

    SELECT
        customer_id,

        COUNT(*) AS total_purchases,

        MIN(purchase_date)
            AS first_purchase_date,

        MAX(purchase_date)
            AS last_purchase_date,

        SUM(purchase_amount)
            AS total_purchase_value

    FROM analytics.vw_customer_purchase_base

    GROUP BY customer_id

)

SELECT
    customer_id,
    total_purchases,
    first_purchase_date,
    last_purchase_date,

    ROUND(
        total_purchase_value,
        2
    ) AS total_purchase_value

FROM customer_summary

ORDER BY total_purchases DESC;
