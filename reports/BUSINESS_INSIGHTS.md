# Business Insights

## Executive takeaways

### 1. Both funnel steps lose about 84% of sessions

Of **1,676,183** sessions with a product view, **272,008** reached a cart (**16.23%**, so 83.8% were lost). Of cart sessions, **42,304** later reached purchase in the same session (**15.55%**, so 84.4% were lost). The strict same-session view-to-purchase rate was **2.52%**.

In absolute terms, view-to-cart loses far more sessions (about 1.40M vs 0.23M). In percentage terms the two steps are nearly equal. Because the ratios are so close, a one-point gain at either step is worth about the same: roughly **+2,600 to +2,700 purchase sessions** over the two months (about +6%), assuming the other step's rate stays unchanged.

**Caveat:** this funnel counts only purchases that follow a qualifying view and cart in the same user-session pair. November's analysis reports 31,524 distinct buyers and 15,234 users meeting that strict sequence. The difference does not prove that carts were built in earlier sessions; cross-session attribution and other event paths have not yet been measured. Report 2.52% as a strict same-session rate, not as overall conversion or a proven lower bound.

**Business implication:** Choose the step to work on by how cheaply it can be tested (product-page changes, cart reminders, checkout friction), not by assuming view-to-cart is the bigger problem. The event data shows where sessions drop, not why.

### 2. December was weaker than November across the main volume measures

December recorded **1,077,624.85** source units of purchase-event revenue, down **29.6%** from November's **1,531,016.90**. Purchase events declined **33.9%**, from **322,417** to **213,176**. Monthly distinct buyers declined **18.8%**, from **31,524** to **25,613**.

Average daily revenue also declined from **51,033.90** to **34,762.09** (**−31.9%**), so the difference is not explained only by December having one more calendar day. Average daily product views fell **19.4%** (69,204 to 55,753), indicating that lower recorded view volume coincided with the revenue decline.

**Interpretation limit:** the lower view volume may have contributed to the sales decline, but it does not explain the full revenue change or prove a cause. The comparison uses recorded event counts, not a fully attributed acquisition or conversion funnel. Promotions, inventory, and tracking changes remain untested.

**Business implication:** Compare daily performance with promotion, inventory, pricing, and data-collection records before drawing a causal conclusion. The current analysis has no marketing or stock variables with which to explain the decline.

### 3. Average purchase-event price rose while event volume fell

Average purchase-event price increased from **4.75** in November to **5.06** in December (about **6.5%**), while purchase-event count fell.

**Business implication:** The mix of recorded purchase events may have shifted toward higher-priced items, but this is not proof of improved customer value or profitability. Validate with order, quantity, margin, and product-mix data.

### 4. Brand revenue and product volume identify different leaders

**runail** led the exported brand ranking with **134,935.92** source units. Product **5560754** led the exported product revenue ranking with **33,227.60** across 172 purchase events. Product **5809910** led purchase-event volume with **3,797** events and **19,604.39** revenue.

**Business implication:** Revenue and event volume answer different questions. Consider reviewing high-revenue products and high-frequency products separately. Product IDs are not product names, so business-facing interpretation needs a trusted catalog mapping.

### 5. Activity retention is low for users first observed after the initial week

Across cohorts first observed from November 8 onward, unweighted mean activity retention was **6.44% on Day 1 (53 cohorts), 1.86% on Day 7 (47), and 0.83% on Day 30 (24)** (medians 6.36%, 1.77%, and 0.79%). The number of cohorts differs by horizon because later cohorts lack a complete observation window.

The November 1 cohort looks higher (**11.99%, 6.84%, 3.88%**). Because the data starts on Nov 1, early first-observed users may include existing customers whose earlier activity is outside the extract; acquisition status is unavailable. Day 1 retention falls to 6.36% by Nov 8, then fluctuates with a mild downward drift later in the period. Excluding Nov 1-7 is a sensitivity analysis, not a verified new-customer cohort definition.

**Business implication:** The measured unweighted mean Day 1 activity retention is about 6.4% for users first observed from Nov 8 onward. Follow up with segmented cohorts if acquisition source or device becomes available, and build purchase-based cohorts to measure repeat purchasing. These are all-event activity rates, not repeat-purchase rates, and the extract cannot distinguish truly new users from returning users.

### 6. Higher-priced product-session pairs were less likely to reach cart in both months

View-to-cart rates declined across price bands in both months: from **12.51%** below 5 to **5.57%** at 20 or more in November, and from **11.43%** to **4.77%** in December. December's view-to-cart rate was lower than November's in every price band. Cart-to-purchase rates ranged from **16.04% to 18.32%** in November and **15.74% to 19.99%** in December; they did not follow the same downward pattern.

Across all bands, viewed product-sessions fell **16.5%** (1,780,545 to 1,486,301) and purchased product-sessions fell **24.4%** (31,693 to 23,967). Aggregate view-to-cart declined from **10.84% to 9.79%**, while cart-to-purchase stayed near **16.4%** (16.42% to 16.48%).

**Interpretation limit:** These are unadjusted product-session rates, not session-level conversion rates. The dataset does not establish that price caused the difference; product mix, brand, availability, and other factors may differ across bands. Values are source price units, with no confirmed currency.

For scale, if December's view-to-cart rate in the 20+ band improved by one percentage point and cart-to-purchase stayed at its observed 19.72%, that would imply about **374 additional purchased product-sessions**. This is an illustrative scenario, not a forecast.

**Business implication:** Treat the pattern as a hypothesis for a controlled product-page experiment for 20+ source-price items. Use view-to-cart as the primary metric and cart-to-purchase as a guardrail, while controlling or stratifying for brand and product availability.

## Data quality affects decisions

- Only **1.25%** of purchase events have category metadata. Category-level conclusions are not reliable for the full purchase population.
- Brand metadata is present for **57.13%** of purchase events. Brand rankings describe the branded subset, not every purchase event.
- Revenue uses recorded event prices; currency is unspecified and quantity/order data is not part of this calculation.
- Monthly buyer counts overlap, so adding them does not produce unique customers for the two-month period.
- Full-row comparisons found 258 exact purchase-row matches (0.05% of purchase events) and 392,388 exact `remove_from_cart` row matches (24.68% of those events). Excluding exact purchase matches changes recorded revenue by 1,113.53 source units. Identical event fields do not prove that records are ingestion errors, so they have not been removed.
- The strict same-session funnel excludes any purchase that does not meet its view → cart → purchase sequence. The reasons for unmatched purchase sessions, including whether they were cross-session, are not yet established.
- Of 65,293 purchase sessions, 42,304 (64.8%) met the strict sequence; 16,328 had no view, 6,292 had no cart after the first view, and 369 had no purchase after a qualifying cart. These paths describe same-session events only.

## Recommended next steps

1. A/B test product-page changes for 20+ source-price items; use view-to-cart as the primary metric and cart-to-purchase as a guardrail. Treat the estimated 374-purchase-session lift as a scenario, not a forecast.
2. Investigate the exact-row matches against source/export behavior before deciding whether any records should be excluded.
3. Improve category and brand metadata coverage; quantify coverage in any business-facing report.
4. Add device, traffic-source, inventory, and promotion context to investigate funnel and monthly changes.
5. Build purchase-based cohorts if the retention KPI is intended to mean repeat purchasing.
6. Validate event-level price against order-level revenue and quantity data before using financial labels.
7. Track funnel conversion and retention over more months to distinguish persistent patterns from short-term variation.
