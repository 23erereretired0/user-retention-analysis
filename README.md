# User Retention & Funnel Drop-off Analysis

**Tools:** SQL · Python (Pandas, Matplotlib, Seaborn) · Google Analytics · Excel

## Overview
A structured data analysis project examining user retention patterns and funnel drop-off behaviour in a SaaS onboarding flow. The goal was to identify where users were disengaging and surface actionable, data-backed recommendations to improve conversion.

## Problem Statement
High drop-off rates during onboarding are one of the most common and costly issues in SaaS products. This project simulates a real-world analyst workflow: starting from raw behavioural data, building a retention cohort model, and mapping a step-by-step funnel to find the biggest leaks.

## Methodology

### 1. Data Collection & Cleaning
- Generated a realistic synthetic dataset of 2,000 users across 6 onboarding funnel steps
- Cleaned and structured data using **Pandas** (handling nulls, duplicates, type casting)
- Organised cohorts by signup week for retention tracking

### 2. Retention Cohort Analysis (SQL + Python)
- Wrote SQL queries to calculate Week-0 to Week-8 retention rates per cohort
- Visualised a **retention heatmap** using Seaborn to spot cohort-level decay patterns
- Identified that average Week-4 retention dropped to ~28%, with a steep cliff between Week 1 and Week 2

### 3. Funnel Drop-off Analysis
- Mapped 6-step onboarding funnel: Signup → Email Verify → Profile Setup → Feature Tour → First Action → Subscription
- Calculated step-by-step conversion rates; found **3 high-impact drop-off points**:
  - Email Verify → Profile Setup: **42% drop** (largest single drop)
  - Feature Tour → First Action: **31% drop**
  - First Action → Subscription: **27% drop**
- Built bar charts and funnel visualisations using **Matplotlib**

### 4. Recommendations
| Drop-off Point | Insight | Recommendation |
|---|---|---|
| Email Verify → Profile Setup | Friction too early | Delay mandatory profile setup; let users explore first |
| Feature Tour → First Action | Tour not converting intent | Replace passive tour with interactive guided action |
| First Action → Subscription | Value not felt yet | Add a usage milestone trigger before paywall |

### 5. A/B Testing Framework
- Designed an A/B testing plan to validate the top recommendation (delayed profile setup)
- Defined success metrics: Week-2 retention rate, time-to-first-action, subscription conversion

## Key Findings
- **Overall funnel conversion:** 100% → 18.3% (Signup to Subscription)
- **Biggest leak:** Step 2 (42% drop) — fixing this alone could lift end-conversion by ~8–10%
- **Retention cliff:** Week 1 → Week 2 is the most critical window for intervention

## Files
| File | Description |
|---|---|
| `data/synthetic_user_data.csv` | Simulated dataset (2,000 users, 6 funnel steps) |
| `notebooks/retention_analysis.ipynb` | Full analysis notebook |
| `notebooks/funnel_analysis.ipynb` | Funnel drop-off notebook |
| `outputs/retention_heatmap.png` | Cohort retention heatmap |
| `outputs/funnel_chart.png` | Funnel conversion bar chart |
| `sql/retention_query.sql` | SQL cohort retention query |
| `sql/funnel_query.sql` | SQL funnel conversion query |

## How to Run
```bash
pip install pandas matplotlib seaborn jupyter
jupyter notebook notebooks/retention_analysis.ipynb
```

## Skills Demonstrated
`Data Analysis` · `SQL` · `Python` · `Cohort Analysis` · `Funnel Analysis` · `Data Visualization` · `A/B Testing` · `KPI Definition` · `SaaS` · `User Research`
