SELECT * FROM phonepe_analytics_db.phonepe_transactions;
-- PhonePe's growth team needs to categorize every record into two distinct strategic cohorts:--
SELECT year,
quarter,
category,
CASE WHEN category = "Peer-to-peer payments" THEN "P2P Engagement" ELSE "Commercial Noise" 
END AS engagement_type,
SUM(transaction_count) AS total_cohort_transactions
FROM phonepe_analytics_db.phonepe_transactions
GROUP BY year,
quarter,
category;

WITH Annual_CategoryVolume_CTE AS (
    -- Calculate the total transaction volume for each category per year --
    SELECT 
        year,
        category,
        SUM(transaction_amount) AS category_volume
    FROM phonepe_analytics_db.phonepe_transactions
    GROUP BY 
        year, 
        category
)
-- Use a window function to find the global annual total and calculate the percentage share --
SELECT 
    year,
    category,
    ROUND(category_volume, 2) AS category_volume,
    
    -- (Category Volume / Grand Annual Total Volume across all categories) * 100 --
    ROUND(
        (category_volume / SUM(category_volume) OVER(PARTITION BY year)) * 100, 
        2
    ) AS volume_percentage_contribution
FROM Annual_CategoryVolume_CTE
-- Filter the final output to isolate only Peer-to-Peer payments --
WHERE category = 'Peer-to-peer payments'
ORDER BY year ASC;

WITH QuarterlyVolume_CTE AS (
    -- Aggregate global ecosystem volumes grouped by year and quarter --
    SELECT 
        year,
        quarter,
        SUM(transaction_amount) AS current_quarter_volume
    FROM phonepe_analytics_db.phonepe_transactions
    GROUP BY year, quarter
),
LagVolume_CTE AS (
    -- Grab the previous quarter's volume using LAG so we don't repeat the code later --
    SELECT 
        year,
        quarter,
        current_quarter_volume,
        LAG(current_quarter_volume, 1) OVER(ORDER BY year ASC, quarter ASC) AS previous_quarter_volume
    FROM QuarterlyVolume_CTE
)
-- Run the final growth velocity calculation using clean, short aliases --
SELECT 
    year,
    quarter,
    ROUND(current_quarter_volume, 2) AS current_quarter_volume,
    ROUND(previous_quarter_volume, 2) AS previous_quarter_volume,
    
    -- Execute a clean, simple statement for the QoQ percentage growth --
    ROUND
        ((current_quarter_volume - previous_quarter_volume) / NULLIF( previous_quarter_volume, 0) * 100, 
        2
    ) AS qoq_growth_percentage
FROM LagVolume_CTE
ORDER BY year ASC, quarter ASC;