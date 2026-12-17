-- Run from the repository root with DuckDB.
-- Unit of analysis: one (user_id, user_session, product_id) combination.
-- Rates are product-within-session rates, not session-level funnel rates.
WITH product_sessions AS (
    SELECT
        user_id,
        user_session,
        product_id,
        MEDIAN(price) AS price,
        MIN(event_time) FILTER (
            WHERE event_type = 'view'
        ) AS first_view,
        MIN(event_time) FILTER (
            WHERE event_type = 'cart'
        ) AS first_cart,
        MAX(event_time) FILTER (
            WHERE event_type = 'purchase'
        ) AS last_purchase
    FROM read_csv_auto('data/raw/2019-*.csv')
    WHERE price > 0
      AND user_session IS NOT NULL
    GROUP BY
        user_id,
        user_session,
        product_id
)
SELECT
    CASE
        WHEN price < 5 THEN '1: under 5'
        WHEN price < 10 THEN '2: 5 to 10'
        WHEN price < 20 THEN '3: 10 to 20'
        ELSE '4: 20+'
    END AS price_band,
    COUNT(*) AS viewed_product_sessions,
    COUNT(*) FILTER (
        WHERE first_cart >= first_view
    ) AS carted_product_sessions,
    COUNT(*) FILTER (
        WHERE first_cart >= first_view
          AND last_purchase >= first_cart
    ) AS purchased_product_sessions,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE first_cart >= first_view
        ) / COUNT(*),
        2
    ) AS view_to_cart_pct,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE first_cart >= first_view
              AND last_purchase >= first_cart
        ) / NULLIF(
            COUNT(*) FILTER (
                WHERE first_cart >= first_view
            ),
            0
        ),
        2
    ) AS cart_to_purchase_pct
FROM product_sessions
WHERE first_view IS NOT NULL
GROUP BY price_band
ORDER BY price_band;
