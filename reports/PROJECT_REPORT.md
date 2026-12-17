# Product Analytics Project Report

## Executive summary

This project analyzes two months of e-commerce event data from the REES46 Cosmetics Shop dataset. It uses DuckDB and Python notebooks to explore user behavior, build a sequential session funnel, calculate daily cohort activity retention, and summarize sales and product performance. Results are presented in a Power BI dashboard and selected static figures in the README.

The dataset contains **8,169,123 events** and **681,661 distinct users**. Across November and December 2019, there are **535,593 purchase events** with recorded price totaling **2,608,641.75 source units**. The source does not identify a currency.

The strict same-session funnel records **1,676,183 view sessions**, **272,008 cart sessions**, and **42,304 purchase sessions**, for a same-session view-to-purchase rate of **2.52%**. December's recorded revenue and purchase-event volume are lower than November's. The result is descriptive; this analysis does not identify the cause of the decline.

## Business question

How did users move from product discovery to purchase, how did activity change after users first appeared in the dataset, and which brands and products contributed most to recorded purchase-event revenue?

## Data and tools

- **Source:** REES46 E-commerce Events History – Cosmetics Shop, November and December 2019 extracts.
- **Files:** `data/raw/2019-Nov.csv` and `data/raw/2019-Dec.csv`.
- **Event attributes used:** event time and type, product, category, brand, price, user, and session identifiers.
- **Tools:** DuckDB SQL, pandas, NumPy, Matplotlib, Seaborn, Jupyter, and Power BI.
- **Analysis workflow:** exploration → session funnel → retention → product performance → validation checks → monthly price-band funnel notebook.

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
- Strict same-session view-to-purchase rate = qualifying purchase sessions ÷ view sessions. This is not a cross-session conversion metric.

### Cohort activity retention

Each user is assigned to the date of their first observed event in the available extract. Daily activity is deduplicated to one user per activity date, then grouped by cohort date and days since cohort start. Retention is active users on a cohort day divided by cohort size. Days without a full observation window are left blank.

This measures **activity retention across all event types**, not repeat-purchase retention. The available period supports Day 0–30 analysis for sufficiently early cohorts only.

### Product and sales performance

Purchase events are aggregated by month, brand, and product. Recorded revenue is calculated as the sum of `price` on purchase events; average price is the mean price per purchase event. The product and brand exports are top-20 lists, ranked by revenue or purchase volume as indicated by the export.

### Price-band funnel

The notebook groups events by month, `(user_id, user_session, product_id)`, uses median positive event price for the group, and retains groups with a product view. Cart and purchase events are counted only when their timestamps are at or after the preceding funnel event. Since a session may contain multiple products, these are product-session observations, not the session-level funnel units reported above.

## Results

### Funnel

| Stage | Sessions | Rate |
|---|---:|---:|
| Viewed product | 1,676,183 | 100.00% of view sessions |
| Added to cart | 272,008 | 16.23% of view sessions |
| Purchased | 42,304 | 15.55% of cart sessions; 2.52% strict same-session |

About 84% of sessions are lost at each step (83.8% before cart, 84.4% between cart and purchase). Most view sessions do not reach the cart stage in absolute terms, but the *percentage* lost is nearly the same at both steps.

**Interpretation limit:** the funnel is strict and same-session. The November analysis reports 31,524 distinct buyers and 15,234 distinct users meeting the strict sequence (about 48% of those buyers). This difference does not establish why other buyers were not captured; they may have had a different event path or missing events, among other possibilities. Cross-session attribution has not been measured, so 2.52% should be reported only as the strict same-session rate, not as the shop's overall conversion or a proven lower bound.

### Monthly price-band funnel (product within session)

| Month | Median price band (source units) | Viewed product-sessions | Carted | Purchased | View-to-cart | Cart-to-purchase |
|---|---|---:|---:|---:|---:|---:|
| November | Under 5 | 919,842 | 115,116 | 18,547 | 12.51% | 16.11% |
| November | 5 to 10 | 434,083 | 47,027 | 7,543 | 10.83% | 16.04% |
| November | 10 to 20 | 221,846 | 19,516 | 3,576 | 8.80% | 18.32% |
| November | 20+ | 204,774 | 11,409 | 2,027 | 5.57% | 17.77% |
| December | Under 5 | 725,932 | 82,997 | 13,060 | 11.43% | 15.74% |
| December | 5 to 10 | 377,527 | 37,741 | 5,992 | 10.00% | 15.88% |
| December | 10 to 20 | 193,101 | 15,656 | 3,129 | 8.11% | 19.99% |
| December | 20+ | 189,741 | 9,057 | 1,786 | 4.77% | 19.72% |

View-to-cart rates were lower for higher price bands in both months, and were lower in December than November within every band. Cart-to-purchase rates did not follow the same downward pattern. These are descriptive product-session comparisons; they do not show that price caused the difference and should not be compared directly with the session-level funnel.

Across price bands, viewed product-sessions fell from **1,780,545** in November to **1,486,301** in December (**−16.5%**), and purchased product-sessions fell from **31,693** to **23,967** (**−24.4%**). Aggregate product-session view-to-cart declined from **10.84%** to **9.79%**, while cart-to-purchase stayed near **16.4%** (**16.42%** and **16.48%**).

For the December 20+ price band, a one-percentage-point increase in view-to-cart would imply about **374 additional purchased product-sessions** if the observed cart-to-purchase rate stayed constant. This is an illustrative scenario, not a forecast or causal estimate.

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
- Product-view events were **2,076,132** in November and **1,728,331** in December, a **16.7%** decrease in monthly totals. After accounting for the different month lengths, average daily views fell from **69,204** to **55,753** (**−19.4%**).

Daily average recorded revenue was 51,033.90 in November and 34,762.09 in December (**−31.9%**). Lower recorded view volume coincided with the sales decline, but this alone does not establish that traffic caused it or explain the full change. The monthly distinct-buyer figures are not a two-month unique-customer total; users active in both months are counted once in each month.

### Retention

| Cohort group | Day 1 | Day 7 | Day 30 |
|---|---:|---:|---:|
| First observed Nov 8 onward, unweighted mean | 6.44% (n=53) | 1.86% (n=47) | 0.83% (n=24) |
| First observed Nov 8 onward, median | 6.36% (n=53) | 1.77% (n=47) | 0.79% (n=24) |
| All mature cohorts, unweighted mean | 6.81% (n=60) | 2.12% (n=54) | 1.16% (n=31) |
| Nov 1 cohort only | 11.99% | 6.84% | 3.88% |

Means and medians are calculated across daily cohort rates, not weighted by cohort size. Each horizon has a different number of eligible cohorts because later cohorts do not have a complete observation window.

The Nov 1 cohort is the highest in the data and should not be used as a representative headline. The extract starts on Nov 1, so first-observed users in the early period may include existing customers whose earlier activity is outside the data. The available fields cannot confirm their acquisition status. Day 1 rates fall from 11.99% on Nov 1 to 6.36% on Nov 8, then fluctuate with a mild downward drift later in December (see `docs/retention_warmup.png`). Excluding Nov 1-7 is a sensitivity choice, not proof that later cohorts are all new customers. The dashboard's weekly table also has an early bin (week of 10/27/2019) that averages only the Nov 1 and Nov 2 cohorts; weekly rates are currently unweighted means of daily rates.

These are activity-based rates. They should not be described as the percentage of users who made repeat purchases.

### Brand and product performance

- **runail** had the highest recorded brand revenue in the export: **134,935.92 source units** across 44,198 purchase events.
- The highest-revenue product in the product-performance export was product **5560754**, with **33,227.60** recorded revenue across 172 purchase events.
- The highest-volume product was **5809910**, with **3,797** purchase events and **19,604.39** recorded revenue.
- Category coverage is only **1.25%** of purchase events. Brand coverage is **57.13%** of purchase events. These rankings and comparisons must be interpreted with those coverage limits in mind.

## Interpretation and recommendations

1. Treat the price-band difference as a hypothesis: A/B test product-page changes for 20+ source-price items, using view-to-cart as the primary metric and cart-to-purchase as a guardrail. Track performance by band and month. The 1-point scenario above is not a forecast.
2. Test changes at both session-funnel steps rather than assuming one is the problem. A one-point gain at either step is worth about 2,600-2,700 purchase sessions over the two months, holding the other rate constant.
3. Compare November and December at daily level and validate business context such as promotions, inventory, and collection changes before explaining the decrease.
4. Improve product-category metadata before using category-level results for assortment or merchandising decisions.
5. Monitor brand coverage and avoid interpreting missing brand as zero performance.
6. If repeat purchasing is the business question, create a separate purchase-based cohort definition using first purchase date and subsequent purchase activity. The current unweighted Day 1 activity mean is 6.44% for first-observed cohorts from Nov 8 onward; do not describe this as new-user retention without acquisition dates.
7. Confirm the currency and whether each event's `price` represents the intended revenue measure before reporting financial results as currency, GMV, or order value.

## Limitations

- Only two months of data are available; longer-term retention and seasonality are not assessed.
- Category and brand fields have substantial missingness.
- Revenue is a sum of event-level prices. There is no verified quantity or order identifier in the measures used here.
- Monthly unique buyers overlap across months.
- Full-data validation found exact full-row matches across source fields: 249 view rows (0.01%), 37,658 cart rows (1.68%), 392,388 `remove_from_cart` rows (24.68%), and 258 purchase rows (0.05%). Excluding only exact purchase-row matches as a sensitivity check changes recorded purchase revenue from 2,608,641.75 to 2,607,528.22 source units. The raw counts remain the reported values because identical rows alone do not prove an ingestion error; investigate provenance before deduplicating.
- Among purchase sessions with a non-null session ID, 42,304 of 65,293 (64.8%) met the strict same-session sequence. Of the remainder, 16,328 had no view in the session, 6,292 had no cart after the first view, and 369 had no purchase after a qualifying cart. These are same-session path classifications, not cross-session attribution.
- The `bpw.style` brand's 20,000 purchase events were distributed across 61 dates; this is not a one-day 20,000-event cap. The data does not establish why the overall total is exactly 20,000.
- There were 82 `user_session` IDs associated with more than one user, accounting for the 96 additional `(user_id, user_session)` pairs in the funnel compared with grouping by session ID alone.
- The funnel is strict and same-session; cross-session attribution has not been measured, and the 2.52% rate is not a verified overall conversion rate.
- The extract is left-censored at Nov 1. First-observed users may include existing customers, but acquisition status is unavailable; excluding the first week does not verify that later cohorts are new.
- Results are observational and cannot establish why conversion or sales changed.
- Price-band rates use product-session observations; they are not session conversion rates and are not adjusted for product mix, brand, inventory, or other confounders.
- Raw data source license and redistribution terms should be verified before publishing the dataset or derivative data.

## Reproducibility

Install dependencies from `requirements.txt`, place the two raw CSV files in `data/raw/`, and run notebooks 01 to 06 from the `notebooks/` directory. Notebook 06 regenerates the monthly price-band export.
