# Deskify: Where an Office Supplies Retailer Makes (and Loses) Money

**Tools:** Power BI
**Role:** Independent practice project

## Problem

Deskify, an office supplies retailer, had four years of order data (2009–2012) across products, customers and regions, but no single view connecting revenue, profit and where that profit actually comes from. A $14.7M revenue figure says little on its own if a chunk of the product range is quietly losing money underneath it.

## Approach

I built a two-page Power BI dashboard (Product and Customer views) covering profit by state, category, sub-category and individual product, order volume by shipping mode, and profit by customer segment and by name, with year and category filters throughout.

## Findings

![Deskify Office Supplies Report](assets/deskify-overview.png)

- Office Supplies drives **65% of total profit** from the lowest-revenue category, while Technology, despite strong sales, contributes the smallest share.
- **Copiers are the only sub-category losing money** (-$16K), sitting alongside sixteen other profitable sub-categories.
- **Corporate customers are the most profitable segment** ($0.53M), ahead of Home Office, Consumer and Small Business, though the gap between segments is narrower than the gap between regions.
- Profit is heavily concentrated by region, with **Northwest Territories alone accounting for over a third of total profit** ($569K of $1.52M).

## Recommendation

I'd use this as a starting point to ask why Copiers lose money specifically (whether it's a pricing, cost, or returns issue) rather than cutting the category outright, since one bad sub-category among seventeen isn't yet evidence of a wider problem. The regional concentration is the bigger thing I'd want someone closer to the business to weigh in on, since it's not obvious from the dashboard alone whether that reflects where Deskify's customers are, or an uneven sales effort.

---

*Dashboard screenshot above. The [Power BI file](Deskify_Dashboard.pbix) is in this folder; the underlying dataset is held inside it rather than as a separate file.*
