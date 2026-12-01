# SQL Analysis Findings
## Product Funnel, Conversion & Customer Retention Analytics

### 1. Dataset Overview

**Source:** Google Analytics 4 Public Sample E-commerce Dataset  
**Platform:** Google BigQuery  
**Analysis period:** November 1, 2020 – January 31, 2021

| Metric | Result |
|---|---:|
| Total events | 4,295,584 |
| Unique users | 270,154 |
| Number of days | 92 |

### 2. Event Analysis

The most frequently recorded events were:

| Event | Total events |
|---|---:|
| page_view | 1,350,428 |
| user_engagement | 1,058,721 |
| scroll | 493,072 |
| view_item | 386,068 |
| session_start | 354,970 |
| purchase | 5,692 |

### 3. Data Quality

Initial checks found:
- No missing user IDs.
- No missing event timestamps.
- No missing event names.
- All 5,692 purchase events had recorded revenue values.

Transaction ID investigation identified:
- 5,692 purchase events.
- 23 NULL or blank transaction IDs under the initial check.
- 4,452 distinct transaction ID values.
- 327 repeated transaction ID values.
- 1,217 extra events associated with repeated IDs.

**Additional observation:** The literal value `(not set)` appeared in 883 purchase events. This requires separate treatment from NULL and blank values when evaluating transaction ID quality.

### 4. Purchase Funnel Analysis

The session-based funnel produced these results:

| Funnel stage | Sessions |
|---|---:|
| Product views | 77,020 |
| Added to cart | 12,883 |
| Started checkout | 4,420 |
| Completed purchase | 2,313 |

Conversion rates:
- Product view to cart: 16.73%
- Cart to checkout: 34.31%
- Checkout to purchase: 52.33%
- Overall product view to purchase: 3.00%

The largest drop-off occurred between product viewing and adding an item to the cart.

### 5. Customer Retention

Cohorts were created using each user's first observed activity month.

| Cohort | Cohort size | Month 1 retention | Month 2 retention |
|---|---:|---:|---:|
| November 2020 | 79,421 | 5.86% | 1.52% |
| December 2020 | 99,664 | 2.53% | Not available |
| January 2021 | 91,069 | Not available | Not available |

January's later retention periods are unavailable because the dataset ends in January 2021.

### 6. Traffic Source and Device Analysis

Traffic sources and device categories were explored to understand how users interact with the store.

Google was the largest displayed traffic-source and device combination by event volume, with desktop accounting for 865,700 events.

Note: The GA4 `traffic_source.source` field represents first-user acquisition source, not necessarily the source of an individual purchase session.

### 7. Revenue Analysis

| Metric | Result |
|---|---:|
| Purchase events | 5,692 |
| Unique purchasing users | 4,419 |
| Distinct transaction IDs | 4,452 |
| Total recorded revenue | $362,165 |
| Average revenue per purchase event | $63.63 |

These are preliminary event-level revenue figures. Repeated and missing transaction IDs need further investigation before treating the average as average order value.

### 8. Key Observations

1. A large proportion of product-view sessions did not progress to adding items to the cart.
2. The checkout-to-purchase conversion rate was higher than the earlier funnel-stage conversion rates.
3. November's first-observed cohort had higher subsequent monthly activity retention than December's cohort.
4. Purchase-event records contain transaction ID inconsistencies that require careful handling.
5. Revenue reporting should account for repeated and unavailable transaction IDs.

### 9. Methodological Limitations

- The dataset covers only 92 days.
- First-observed activity is used as a proxy for cohort membership, not actual signup date.
- The funnel is session-based and does not enforce the same product across all stages.
- Repeated transaction IDs do not necessarily prove duplicate orders.
- Event-level revenue should not automatically be interpreted as unique-order revenue.

### 10. Next Steps

- Complete transaction ID validation.
- Perform additional analysis using Python.
- Build an interactive Power BI dashboard.
- Develop business recommendations from the combined findings.
