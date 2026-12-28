# Shopora: Where E-Commerce Growth Is Quietly Losing Money

**Tools:** Excel, Power BI
**Role:** Independent capstone project (10Alytics Data Analytics programme)

## Problem

Shopora's CFO came to the analytics team with a pattern that didn't add up: revenue had grown every year since 2024, but profit hadn't followed. November and December brought in the most sales and the least profit of any months. Nobody had added up what discounts and returns actually cost, and nobody had checked whether orders arrived on the date customers were promised. The brief was to find out which of those three things was really hurting the business, and say what to do about it.

## Approach

Working from a raw multi-table export (orders, order items, products, customers, returns), I cleaned and modelled the data, then built a three-page Power BI dashboard (Executive Overview, Profit & Returns, and Delivery & Customers) answering ten business questions I was given, plus one I chose myself.

## Findings

- **Discounts and refunds together cost £240K, 1.5× the £164K net profit** they were supposedly protecting.
- **Peak season looks busiest, not healthiest**: November and December carry double the discount rate of the rest of the year (14.4% vs 8.1%), and a lower margin (10.6% vs 14.9%). November alone brings in £193K at just 8.7% margin, the weakest month of the year.
- **Discounts of 25% or more lose money on every sale** (-27.7% at the deepest tier), while smaller discounts still turn a profit.
- A **Premium customer is worth roughly 5× any other segment** (22% of customers, 59% of profit), yet Premium is treated the same as every other tier in how discounts are applied.
- **Central and East regions are breaking the delivery promise badly** (32% and 44% on-time, against 60.7% overall), and later deliveries clearly come back more: returns climb from 7.4% on-time to 10.7% at 3–4 days late.
- **Orders under £20 lose money after shipping** (-16.5% margin): the smallest basket size is actively unprofitable to fulfil.

## Recommendation

I'd start by capping discounts at 20% rather than letting each product manager set their own, since 25%+ discounts show up as loss-making in the data itself. I'd also separate the November/December push from the rest of the year when judging category managers, since right now the biggest month is quietly the worst one for margin. On delivery, Central and East look like the first places worth checking: if a courier or warehouse issue is driving the low on-time rate there, it may be feeding returns too. None of this is a finished answer, but it's a reasonable place to start testing.

---

*Full [dataset](Shopora_Dataset.xlsx), [Power BI file](Shopora_Capstone_Dashboard.pbix) and [dashboard PDF](Shopora_Capstone_Dashboard.pdf) are in this folder. Figures are in GBP, as supplied in the original dataset.*
