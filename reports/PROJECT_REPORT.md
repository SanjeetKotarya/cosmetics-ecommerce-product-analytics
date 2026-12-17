# Product Analytics Project Report

## Executive summary

This project analyzes two months of e-commerce event data from the REES46 Cosmetics Shop dataset. It uses DuckDB and Python notebooks to explore user behavior, build a sequential session funnel, calculate daily cohort activity retention, and summarize sales and product performance. Results are presented in a Power BI dashboard.

The dataset contains **8,169,123 events** and **681,661 distinct users**. Across November and December 2019, there are **535,593 purchase events** with recorded price totaling **2,608,641.75 source units**. The source does not identify a currency.

The sequential funnel records **1,676,183 view sessions**, **272,008 cart sessions**, and **42,304 purchase sessions**, for an overall view-to-purchase conversion rate of **2.52%**. December's recorded revenue and purchase-event volume are lower than November's. The result is descriptive; this analysis does not identify the cause of the decline.

## Business question

How did users move from product discovery to purchase, how did activity change after users first appeared in the dataset, and which brands and products contributed most to recorded purchase-event revenue?

## Data and tools

- **Source:** REES46 E-commerce Events History – Cosmetics Shop, November and December 2019 extracts.
- **Files:** `data/raw/2019-Nov.csv` and `data/raw/2019-Dec.csv`.
- **Event attributes used:** event time and type, product, category, brand, price, user, and session identifiers.
- **Tools:** DuckDB SQL, pandas, NumPy, Matplotlib, Seaborn, Jupyter, and Power BI.
- **Analysis workflow:** exploration → funnel → retention → product performance.

## Methodology

### Data exploration

The exploration notebook checks file availability, schema, event types, missing values, users, sessions, and event timing. The two monthly files are combined for the analyses.

### Session funnel

The funnel is built from user-session pairs with non-null session identifiers. A session qualifies for:

1. **Viewed product** when it contains a view.
2. **Added to cart** when a cart event occurs after its first view.
3. **Purchased** when a purchase event occurs after a qualifying cart event.

Rates are calculated as:

- View-to-cart = cart sessions ÷ view sessions.
- Cart-to-purchase = purchase sessions ÷ cart sessions.
- Overall conversion = purchase sessions ÷ view sessions.

### Cohort activity retention

Each user is assigned to the date of their first observed event in the available extract. Daily activity is deduplicated to one user per activity date, then grouped by cohort date and days since cohort start. Retention is active users on a cohort day divided by cohort size. Days without a full observation window are left blank.

This measures **activity retention across all event types**, not repeat-purchase retention. The available period supports Day 0–30 analysis for sufficiently early cohorts only.

### Product and sales performance

Purchase events are aggregated by month, brand, and product. Recorded revenue is calculated as the sum of `price` on purchase events; average price is the mean price per purchase event. The product and brand exports are top-20 lists, ranked by revenue or purchase volume as indicated by the export.

## Results

### Funnel

| Stage | Sessions | Rate |
|---|---:|---:|
| Viewed product | 1,676,183 | 100.00% of view sessions |
| Added to cart | 272,008 | 16.23% of view sessions |
| Purchased | 42,304 | 15.55% of cart sessions; 2.52% overall |

Most view sessions do not reach the cart stage. This identifies a point for further investigation, but the event data alone cannot determine why users leave.

### Monthly sales and purchase activity

| Month | Purchase events | Monthly distinct buyers | Recorded revenue (source units) | Average purchase-event price |
|---|---:|---:|---:|---:|
| November 2019 | 322,417 | 31,524 | 1,531,016.90 | 4.75 |
| December 2019 | 213,176 | 25,613 | 1,077,624.85 | 5.06 |

December versus November:

- Recorded revenue: **−29.6%**
- Purchase events: **−33.9%**
- Monthly distinct buyers: **−18.8%**
- Average purchase-event price: approximately **+6.5%**

Daily averages also declined: average daily recorded revenue was 51,033.90 in November and 34,762.09 in December. The monthly distinct-buyer figures are not a two-month unique-customer total; users active in both months are counted once in each month.

### Retention

For the November 1, 2019 cohort, observed activity retention was:

- Day 1: **11.99%**
- Day 7: **6.84%**
- Day 30: **3.88%**

These are activity-based rates. They should not be described as the percentage of users who made repeat purchases.

### Brand and product performance

- **runail** had the highest recorded brand revenue in the export: **134,935.92 source units** across 44,198 purchase events.
- The highest-revenue product in the product-performance export was product **5560754**, with **33,227.60** recorded revenue across 172 purchase events.
- The highest-volume product was **5809910**, with **3,797** purchase events and **19,604.39** recorded revenue.
- Category coverage is only **1.25%** of purchase events. Brand coverage is **57.13%** of purchase events. These rankings and comparisons must be interpreted with those coverage limits in mind.

## Interpretation and recommendations

1. Investigate the view-to-cart transition with additional segmentation and instrumentation. Check product-page engagement, availability, pricing, and traffic source before attributing the drop-off to any one cause.
2. Compare November and December at daily level and validate business context such as promotions, inventory, and collection changes before explaining the decrease.
3. Improve product-category metadata before using category-level results for assortment or merchandising decisions.
4. Monitor brand coverage and avoid interpreting missing brand as zero performance.
5. If repeat purchasing is the business question, create a separate purchase-based cohort definition using first purchase date and subsequent purchase activity.
6. Confirm the currency and whether each event's `price` represents the intended revenue measure before reporting financial results as currency, GMV, or order value.

## Limitations

- Only two months of data are available; longer-term retention and seasonality are not assessed.
- Category and brand fields have substantial missingness.
- Revenue is a sum of event-level prices. There is no verified quantity or order identifier in the measures used here.
- Monthly unique buyers overlap across months.
- Results are observational and cannot establish why conversion or sales changed.
- Raw data source license and redistribution terms should be verified before publishing the dataset or derivative data.

## Reproducibility

Install dependencies from `requirements.txt`, place the two raw CSV files in `data/raw/`, and run the notebooks in numerical order from the `notebooks/` directory. See the root [README](../README.md) for setup and repository details.
