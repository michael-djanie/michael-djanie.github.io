# Nexus Retail: Releasing Cash from Slow-Moving Stock

**Tools:** PostgreSQL · SQL (window functions, CTEs, correlated subqueries) · Power BI
**Role:** Independent capstone project

## Problem

Nexus Retail Group is a direct-to-consumer electronics retailer based in Ontario, Canada (250+ employees, founded 2018). Across four product categories (electronics, smartphones, laptops and home appliances), the business had **CA$8.13M tied up in stock**, but no clear, evidenced view of *where* that cash was stuck or *why*: was it slow-moving inventory, weak promotions, or the business simply not reacting to economic conditions like inflation and GDP?

## Approach

Three tables were restored into PostgreSQL and joined: 1,500 sales records, 1,375 products, and 1,019 days of economic indicators (inflation, GDP, seasonality). They were used to answer nine specific business questions, each tied to a named assumption agreed up front (e.g. "high inflation" = inflation ≥ 3%, "slow-moving product" = sold only once in five years, "expensive product" = cost above the dataset average).

Techniques used across the nine queries:
- `RANK()` / `DENSE_RANK()` and `PARTITION BY` for tiered comparisons
- `CASE` statements for business-rule classification
- `WITH` (CTEs) to pre-aggregate monthly GDP before joining
- `HAVING` to isolate products sold exactly once, after grouping
- A correlated subquery (`WHERE cost > (SELECT AVG(cost) FROM sales)`) to flag above-average-cost stock
- `SUM(...) OVER ()` to express each category's share of total stock

The nine queries and their results were then brought together in a Power BI dashboard built for a non-technical audience (cash tied up, inventory split by category, promotion lift, inflation sensitivity).

## Findings

![Nexus Retail Group dashboard](assets/nexus-overview.png)

- **91.5% of all 1,375 products sold only once** in five years, and those slow movers hold **CA$6.83M of the CA$8.13M** total stock value: the problem is concentrated, not spread evenly.
- **Promotions show no measurable lift**: products on promotion sold at 1.09 units/product on average, against 1.07–1.13 for products never promoted; promotion share barely shifts between peak season (48.4%) and slow season (48.3%), so promotions aren't even timed to demand.
- **Laptops are the most inflation-sensitive category**: sales fall by 17 units (-8.5%) once inflation reaches 3% or higher, while electronics sales actually rise.
- **Ordering barely reacts to the economy**: 49% of cash tied up in stock sits in low-GDP months versus 51% in high-GDP months; almost no difference, despite GDP being a leading indicator the business already tracks.
- Stock consistently **peaks in October**, the only month to appear in the top four by units held in every year of the dataset.

## Recommendation

Based on what the data shows, here's what I'd suggest to the Executive Committee:

1. **Review stock limits product by product**, starting with the ten slowest movers, which alone hold CA$189K, rather than reordering on a fixed schedule.
2. **Order less ahead of the August–October build-up**, if supplier lead times allow it, since waiting until October looks too late.
3. **Treat 3% inflation as a signal to slow laptop orders specifically**, and sell down existing electronics stock before buying more.
4. **Test promotions on a slice of electronics before spending further on them**, since the data doesn't show a lift to justify the current level of spend.

I'd frame the first ask to the business as approving a stock review, starting with those ten slowest-moving products, a small, low-risk first step rather than a wholesale change.

---

*Full SQL ([`nexus_retail_queries.sql`](nexus_retail_queries.sql)) and the full 20-page presentation ([`Nexus_Project_Presentation.pdf`](Nexus_Project_Presentation.pdf)) are in this folder, alongside the [dashboard export](Nexus_Project_Dashboard.pdf) shown above. The Power BI file is linked from the appendix of the presentation. Dollar figures throughout are Canadian dollars, reflecting Nexus's Ontario base.*
