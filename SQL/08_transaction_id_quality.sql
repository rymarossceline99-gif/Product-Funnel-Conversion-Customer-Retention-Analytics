
-- PROJECT: Product Funnel, Conversion & Customer Retention Analytics
-- ANALYSIS 08: Transaction ID Data Quality

WITH purchases AS (
    SELECT
        NULLIF(TRIM(ecommerce.transaction_id), '') AS transaction_id
    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
    WHERE
        event_name = 'purchase'
),

transaction_counts AS (
    SELECT
        transaction_id,
        COUNT(*) AS event_count
    FROM purchases
    WHERE transaction_id IS NOT NULL
    GROUP BY transaction_id
)

SELECT
    (SELECT COUNT(*) FROM purchases)
        AS total_purchase_events,

    (SELECT COUNTIF(transaction_id IS NULL) FROM purchases)
        AS missing_transaction_ids,

    (SELECT COUNT(*) FROM transaction_counts)
        AS distinct_transaction_ids,

    (SELECT COUNTIF(event_count > 1) FROM transaction_counts)
        AS transaction_ids_repeated,

    (SELECT COALESCE(SUM(event_count - 1), 0)
     FROM transaction_counts)
        AS extra_events_for_repeated_ids;
