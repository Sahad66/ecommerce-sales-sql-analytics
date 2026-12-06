--Transaction Classification Validation

SELECT
    transaction_type,

    COUNT(*) AS total_rows,

    ROUND(
        SUM(line_amount),
        2
    ) AS total_amount,

    COUNT(*) FILTER (
        WHERE quantity < 0
    ) AS negative_quantity_rows,

    COUNT(*) FILTER (
        WHERE invoice_no LIKE 'C%'
    ) AS cancellation_rows

FROM analytics.vw_transaction_classification

GROUP BY transaction_type

ORDER BY transaction_type;


--Additional Classification Test

SELECT
    COUNT(*) AS invalid_classification_rows

FROM analytics.vw_transaction_classification

WHERE
    (
        transaction_type = 'SALE'
        AND NOT (
            quantity > 0
            AND unit_price > 0
            AND invoice_no NOT LIKE 'C%'
        )
    )

    OR

    (
        transaction_type = 'RETURN'
        AND NOT (
            quantity < 0
            AND unit_price > 0
            AND invoice_no LIKE 'C%'
        )
    );


--REVIEW Records

SELECT
    COUNT(*) AS review_rows,

    COUNT(*) FILTER (
        WHERE quantity IS NULL
    ) AS missing_quantity,

    COUNT(*) FILTER (
        WHERE unit_price IS NULL
    ) AS missing_price,

    COUNT(*) FILTER (
        WHERE quantity < 0
          AND (
              invoice_no NOT LIKE 'C%'
              OR invoice_no IS NULL
          )
    ) AS negative_without_cancellation,

    COUNT(*) FILTER (
        WHERE unit_price <= 0
    ) AS non_positive_price

FROM analytics.vw_transaction_classification

WHERE transaction_type = 'REVIEW';