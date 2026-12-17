# Business Insights

## Executive takeaways

### 1. The largest observed funnel loss is before cart

Of **1,676,183** sessions with a product view, **272,008** reached a cart (**16.23%**). Of cart sessions, **42,304** later reached purchase (**15.55%**). Overall view-to-purchase conversion was **2.52%**.

**Business implication:** The view-to-cart step is the largest opportunity indicated by the funnel. Investigate product-page engagement, stock availability, price clarity, and traffic quality. The event data shows where the drop occurs, not its cause.

### 2. December was weaker than November across the main volume measures

December recorded **1,077,624.85** source units of purchase-event revenue, down **29.6%** from November's **1,531,016.90**. Purchase events declined **33.9%**, from **322,417** to **213,176**. Monthly distinct buyers declined **18.8%**, from **31,524** to **25,613**.

Average daily revenue also declined from **51,033.90** to **34,762.09**, so the difference is not explained only by December having one more calendar day.

**Business implication:** Compare daily performance with promotion, inventory, pricing, and data-collection records before drawing a causal conclusion. The current analysis has no marketing or stock variables with which to explain the decline.

### 3. Average purchase-event price rose while event volume fell

Average purchase-event price increased from **4.75** in November to **5.06** in December (about **6.5%**), while purchase-event count fell.

**Business implication:** The mix of recorded purchase events may have shifted toward higher-priced items, but this is not proof of improved customer value or profitability. Validate with order, quantity, margin, and product-mix data.

### 4. Brand revenue and product volume identify different leaders

**runail** led the exported brand ranking with **134,935.92** source units. Product **5560754** led the exported product revenue ranking with **33,227.60** across 172 purchase events. Product **5809910** led purchase-event volume with **3,797** events and **19,604.39** revenue.

**Business implication:** Revenue and event volume answer different questions. Consider reviewing high-revenue products and high-frequency products separately. Product IDs are not product names, so business-facing interpretation needs a trusted catalog mapping.

### 5. Early activity retention declines quickly

For the November 1 activity cohort, retention was **11.99%** on Day 1, **6.84%** on Day 7, and **3.88%** on Day 30.

**Business implication:** Follow up with segmented cohorts and more recent data to determine whether early return behavior varies by acquisition source, product, or customer type. These are all-event activity rates, not repeat-purchase rates.

## Data quality affects decisions

- Only **1.25%** of purchase events have category metadata. Category-level conclusions are not reliable for the full purchase population.
- Brand metadata is present for **57.13%** of purchase events. Brand rankings describe the branded subset, not every purchase event.
- Revenue uses recorded event prices; currency is unspecified and quantity/order data is not part of this calculation.
- Monthly buyer counts overlap, so adding them does not produce unique customers for the two-month period.

## Recommended next steps

1. Improve category and brand metadata coverage; quantify coverage in any business-facing report.
2. Add device, traffic-source, inventory, and promotion context to investigate funnel and monthly changes.
3. Build purchase-based cohorts if the retention KPI is intended to mean repeat purchasing.
4. Validate event-level price against order-level revenue and quantity data before using financial labels.
5. Track funnel conversion and retention over more months to distinguish persistent patterns from short-term variation.
