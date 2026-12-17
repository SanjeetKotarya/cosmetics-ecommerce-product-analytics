# Product Analytics: Cosmetics E-commerce

Product analytics project using the REES46 Cosmetics Shop event data for November and December 2019. The analysis explores product discovery and conversion, customer activity retention, sales trends, and product and brand performance.

## Project highlights

- **8,169,123 events** from **681,661 distinct users** across the two source files.
- **Session conversion:** 1,676,183 view sessions, 272,008 cart sessions, and 42,304 purchase sessions; overall view-to-purchase conversion is **2.52%**.
- **Recorded purchase-event revenue:** 2,608,641.75 source units across 535,593 purchase events. The source does not specify a currency.
- December recorded revenue was **29.6% lower** than November; purchase events were **33.9% lower**.
- Daily cohort activity retention is measured through Day 30.

See the [project report](reports/PROJECT_REPORT.md) for methods and limitations and [business insights](reports/BUSINESS_INSIGHTS.md) for the findings and suggested follow-up.

## Repository contents

```text
.
├── data/
│   ├── processed/                 # Small CSV exports used by Power BI
│   └── raw/                       # Local source CSVs; intentionally not tracked
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_funnel_analysis.ipynb
│   ├── 03_retention_analysis.ipynb
│   └── 04_product_performance_analysis.ipynb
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

4. Obtain the two source CSVs from the original dataset provider, following its applicable terms and license. Place them in `data/raw/` with these exact names:

   ```text
   data/raw/2019-Nov.csv
   data/raw/2019-Dec.csv
   ```

5. Start Jupyter from the `notebooks` directory so the notebooks' relative data paths resolve:

   ```bash
   cd notebooks
   jupyter lab
   ```

6. Run the notebooks in order: data exploration, funnel analysis, retention analysis, then product performance. The analysis notebooks export CSVs to `data/processed/`.
7. Open `PowerBi/dashboard.pbix` in Power BI Desktop to view the dashboard. The report uses the processed exports; refresh or reconfigure data sources as needed for your local setup.

## Metric definitions

- **Funnel:** A qualifying session has a product view; the cart stage requires a later cart event; purchase requires a later purchase event. Rates use view sessions or cart sessions as the relevant denominator.
- **Retention:** Cohort date is each user's first observed activity date in the two-month extract. Subsequent activity includes any event type, not purchases alone. Retention is therefore **activity retention**, not repeat-purchase retention.
- **Revenue:** Sum of recorded `price` values on purchase events. The source does not provide a confirmed currency or a quantity field, so this should not be interpreted as verified GMV, order value, or units sold.
- **Monthly buyers:** `unique_buyers` is distinct users within each month. Summing monthly values double-counts users active in both months.
- **Daily sales export:** `daily_sales.csv` contains monthly averages of daily metrics, not one row per day.

## Limitations

- Category metadata is present on only **1.25%** of purchase events; brand metadata is present on **57.13%**. Category comparisons are consequently highly incomplete, and brand rankings cover only events with a recorded brand.
- The observation period is only two months, limiting long-term retention and trend conclusions.
- A lower December total is an observed difference, not evidence of its cause. Marketing, seasonality, stock, and data-collection changes are not evaluated here.
- The funnel reports session-level progression, not a causal explanation for abandonment.
- The Power BI file and processed exports are retained in the project; review source-data terms before publishing any artifacts that contain or reproduce data.

## Tools

Python, Jupyter, DuckDB, pandas, NumPy, Matplotlib, Seaborn, Power BI.
