# Product Analytics: Cosmetics E-commerce

Product analytics project using the REES46 Cosmetics Shop event data for November and December 2019. The analysis explores product discovery and conversion, customer activity retention, sales trends, and product and brand performance.

## Project highlights

- **8,169,123 events** from **681,661 distinct users** across the two source files.
- **Strict same-session funnel:** 1,676,183 view sessions, 272,008 cart sessions, and 42,304 purchase sessions (view, then cart, then purchase within one session); the strict same-session view-to-purchase rate is **2.52%**.
- **Monthly price-band funnel (product within session):** viewed product-sessions fell **16.5%** from November to December and purchased product-sessions fell **24.4%**. Aggregate view-to-cart declined from **10.84% to 9.79%**, while cart-to-purchase remained near **16.4%**. Higher-priced pairs had lower view-to-cart rates in both months: **12.51% to 5.57%** in November and **11.43% to 4.77%** in December. These descriptive product-session rates are not the session-level funnel above.
- **Recorded purchase-event revenue:** 2,608,641.75 source units across 535,593 purchase events. The source does not specify a currency.
- December recorded revenue was **29.6% lower** than November; purchase events were **33.9% lower** and daily average product views were **19.4% lower**.
- **Activity retention for users first observed from Nov 8 onward:** unweighted cohort means are **6.44% on Day 1 (53 cohorts), 1.86% on Day 7 (47), and 0.83% on Day 30 (24)**. These are not verified new-customer retention rates; the extract has no acquisition date. See the chart below.

## Priority recommendations

These are testable next steps, not causal conclusions from the observational data:

1. **Test product-page changes for items in the 20+ source-price band.** A/B test reviews, clearer benefits, or bundle offers. Primary metric: view-to-cart rate; guardrail: cart-to-purchase rate. In December, a one-percentage-point view-to-cart lift would imply about **370 additional purchased product-sessions** if cart-to-purchase stayed at its observed rate. This is an illustrative scenario, not a forecast.
2. **Investigate December traffic by source and campaign.** Join this dataset to marketing or analytics data; source and campaign attribution are not included here.
3. **Improve measurement quality.** Increase brand/category and order-level metadata coverage; track field completeness and reconcile event-price totals to verified order revenue before using financial labels.

![Dashboard](docs/dashboard.png)

![Monthly price-band funnel rates](docs/price_band_funnel.png)

![Retention by cohort date](docs/retention_warmup.png)

See the [project report](reports/PROJECT_REPORT.md) for methods and limitations and [business insights](reports/BUSINESS_INSIGHTS.md) for the findings and suggested follow-up.

## Repository contents

```text
.
├── data/
│   ├── processed/                 # Small CSV exports used by Power BI, including price_band_funnel.csv
│   └── raw/                       # Local source CSVs; intentionally not tracked
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_funnel_analysis.ipynb
│   ├── 03_retention_analysis.ipynb
│   ├── 04_product_performance_analysis.ipynb
│   ├── 05_validation_checks.ipynb  # data-quality checks to run on the raw files
│   └── 06_price_band_funnel.ipynb
├── docs/                          # dashboard and chart images used in this README
├── PowerBi/
│   └── dashboard.pbix
├── reports/
│   ├── BUSINESS_INSIGHTS.md
│   └── PROJECT_REPORT.md
├── requirements.txt
└── README.md
```

## Data source and setup

The source is identified in the dashboard as **REES46 E-commerce Events History – Cosmetics Shop**. The project uses `2019-Nov.csv` and `2019-Dec.csv`. Raw event files are excluded from Git because of their size and because dataset redistribution rights should be checked before publishing.

1. Install Python 3.10 or later.
2. Create and activate a virtual environment.
3. Install dependencies:

   ```bash
   python -m pip install -r requirements.txt
   ```

4. Download the **eCommerce Events History in Cosmetics Shop** dataset from [Kaggle](https://www.kaggle.com/datasets/mkechinov/ecommerce-events-history-in-cosmetics-shop), following the provider's current terms and license. Place the November and December 2019 source CSVs in `data/raw/` with these exact names:

   ```text
   data/raw/2019-Nov.csv
   data/raw/2019-Dec.csv
   ```

5. Start Jupyter from the `notebooks` directory so the notebooks' relative data paths resolve:

   ```bash
   cd notebooks
   jupyter lab
   ```

6. Run notebooks 01–05 in order: data exploration, funnel analysis, retention analysis, product performance, then validation checks. They export CSVs to `data/processed/`.
7. Open `PowerBi/dashboard.pbix` in Power BI Desktop to view the dashboard. The monthly price-band chart is embedded in this README, so the existing dashboard does not need to be changed; import the CSV into Power BI only if you later want interactive filtering.
8. Run `06_price_band_funnel.ipynb` from the `notebooks/` directory to compare November and December price-band rates and regenerate `data/processed/price_band_funnel.csv`.

## Metric definitions

- **Funnel (strict, same-session):** A session is a `(user_id, user_session)` pair. It qualifies as *view* with a product view, as *cart* only if a cart event follows the first view, and as *purchase* only if a purchase follows that cart, all in the same session. Rates use view sessions or cart sessions as the denominator.
- **Price-band funnel:** Each observation is a `(month, user_id, user_session, product_id)` combination with a positive median event price and at least one view. A session can contribute multiple observations. The cart and purchase counts require timestamps at or after the preceding funnel event; rates are product-session rates and should not be compared directly with the session-level funnel.
- **Retention:** Cohort date is each user's first observed activity date in the two-month extract. Subsequent activity includes any event type, not purchases alone. Retention is therefore **activity retention**, not repeat-purchase retention. Results for cohorts from Nov 8 onward are shown as a sensitivity analysis for possible left-censoring in the first week; the data cannot identify which users are genuinely new.
- **Revenue:** Sum of recorded `price` values on purchase events. The source does not provide a confirmed currency or a quantity field, so this should not be interpreted as verified GMV, order value, or units sold.
- **Monthly buyers:** `unique_buyers` is distinct users within each month. Summing monthly values double-counts users active in both months.
- **Daily sales export:** `daily_sales.csv` contains monthly averages of daily metrics, not one row per day.

## Limitations

- **Funnel caveat:** the funnel counts only a view → cart → purchase sequence within the same user-session pair. The 2.52% is a strict same-session rate, not a measured cross-session or overall customer conversion rate. Purchases that do not meet the sequence have not yet been attributed to cross-session behavior or another cause.
- **Retention observation window:** the extract starts on Nov 1, so first-observed cohorts may include returning customers whose earlier activity is outside the data. Nov 8 onward is a sensitivity window, not a verified new-user population. Retention rates are unweighted cohort means and use different numbers of mature cohorts at each horizon.
- **Full-data validation:** all 8,169,123 raw events were checked. Exact full-row matches were found, including 258 purchase rows (0.05%); excluding those matches would reduce recorded purchase revenue by 1,113.53 source units. These rows are not automatically removed because identical records alone do not prove an ingestion error. Product views also declined (2,076,132 in November and 1,728,331 in December), while `bpw.style`'s 20,000 purchase events span 61 dates rather than forming a one-day cap. See `notebooks/05_validation_checks.ipynb` for all results.
- Category metadata is present on only **1.25%** of purchase events; brand metadata is present on **57.13%**. Category comparisons are consequently highly incomplete, and brand rankings cover only events with a recorded brand.
- The observation period is only two months, limiting long-term retention and trend conclusions.
- A lower December total is an observed difference, not evidence of its cause. Daily average recorded views and revenue both declined; marketing, seasonality, stock, and data-collection changes are not evaluated here.
- The funnel reports session-level progression, not a causal explanation for abandonment.
- The Power BI file and processed exports are retained in the project; review source-data terms before publishing any artifacts that contain or reproduce data.

## Tools

Python, Jupyter, DuckDB, pandas, NumPy, Matplotlib, Seaborn, Power BI.
