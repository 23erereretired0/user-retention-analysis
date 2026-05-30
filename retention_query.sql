-- Cohort Retention Query
-- Calculates Week-0 to Week-8 retention rates per signup cohort

WITH cohorts AS (
    SELECT
        user_id,
        DATE_TRUNC('week', signup_date) AS cohort_week
    FROM users
),
activity AS (
    SELECT
        u.user_id,
        c.cohort_week,
        DATEDIFF('week', c.cohort_week, DATE_TRUNC('week', e.event_date)) AS week_number
    FROM events e
    JOIN users u ON e.user_id = u.user_id
    JOIN cohorts c ON u.user_id = c.user_id
    WHERE DATEDIFF('week', c.cohort_week, DATE_TRUNC('week', e.event_date)) BETWEEN 0 AND 8
),
cohort_sizes AS (
    SELECT cohort_week, COUNT(DISTINCT user_id) AS cohort_size
    FROM cohorts
    GROUP BY cohort_week
),
retention AS (
    SELECT
        a.cohort_week,
        a.week_number,
        COUNT(DISTINCT a.user_id) AS active_users
    FROM activity a
    GROUP BY a.cohort_week, a.week_number
)
SELECT
    r.cohort_week,
    r.week_number,
    r.active_users,
    cs.cohort_size,
    ROUND(100.0 * r.active_users / cs.cohort_size, 1) AS retention_rate_pct
FROM retention r
JOIN cohort_sizes cs ON r.cohort_week = cs.cohort_week
ORDER BY r.cohort_week, r.week_number;
