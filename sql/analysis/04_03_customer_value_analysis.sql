WITH customer_value AS (

    SELECT
        customer_id,

        COUNT(*) AS purchase_count,

        SUM(purchase_amount)
            AS historical_purchase_value,

        AVG(purchase_amount)
            AS average_purchase_value

    FROM analytics.vw_customer_purchase_base

    GROUP BY customer_id

)

SELECT
    customer_id,
    purchase_count,

    ROUND(
        historical_purchase_value,
        2
    ) AS historical_purchase_value,

    ROUND(
        average_purchase_value,
        2
    ) AS average_purchase_value,

    DENSE_RANK() OVER (
        ORDER BY historical_purchase_value DESC
    ) AS customer_value_rank

FROM customer_value

ORDER BY customer_value_rank, customer_id;



-- Business Use
-- এই Analysis থেকে জানা যাবে:
-- - কোন Customer সবচেয়ে বেশি Purchase Value তৈরি করেছে?
-- - High-Value Customer কারা?
-- - Repeat Purchase এবং Customer Value-এর মধ্যে কী সম্পর্ক রয়েছে?