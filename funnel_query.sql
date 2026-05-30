-- Funnel Drop-off Query
-- Maps 6-step onboarding funnel and calculates conversion at each step

WITH funnel_steps AS (
    SELECT
        user_id,
        MAX(CASE WHEN event_type = 'signup'          THEN 1 ELSE 0 END) AS step1_signup,
        MAX(CASE WHEN event_type = 'email_verified'  THEN 1 ELSE 0 END) AS step2_email_verify,
        MAX(CASE WHEN event_type = 'profile_setup'   THEN 1 ELSE 0 END) AS step3_profile,
        MAX(CASE WHEN event_type = 'feature_tour'    THEN 1 ELSE 0 END) AS step4_tour,
        MAX(CASE WHEN event_type = 'first_action'    THEN 1 ELSE 0 END) AS step5_first_action,
        MAX(CASE WHEN event_type = 'subscribed'      THEN 1 ELSE 0 END) AS step6_subscription
    FROM events
    GROUP BY user_id
)
SELECT
    SUM(step1_signup)       AS s1_signup,
    SUM(step2_email_verify) AS s2_email_verify,
    SUM(step3_profile)      AS s3_profile_setup,
    SUM(step4_tour)         AS s4_feature_tour,
    SUM(step5_first_action) AS s5_first_action,
    SUM(step6_subscription) AS s6_subscription,
    ROUND(100.0 * SUM(step2_email_verify) / NULLIF(SUM(step1_signup), 0), 1)       AS conv_s1_s2_pct,
    ROUND(100.0 * SUM(step3_profile)      / NULLIF(SUM(step2_email_verify), 0), 1) AS conv_s2_s3_pct,
    ROUND(100.0 * SUM(step4_tour)         / NULLIF(SUM(step3_profile), 0), 1)      AS conv_s3_s4_pct,
    ROUND(100.0 * SUM(step5_first_action) / NULLIF(SUM(step4_tour), 0), 1)         AS conv_s4_s5_pct,
    ROUND(100.0 * SUM(step6_subscription) / NULLIF(SUM(step5_first_action), 0), 1) AS conv_s5_s6_pct,
    ROUND(100.0 * SUM(step6_subscription) / NULLIF(SUM(step1_signup), 0), 1)       AS overall_conv_pct
FROM funnel_steps;
