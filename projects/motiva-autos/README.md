# Motiva Autos — Customer and Vehicle Sales Analysis

**Tools:** SQL (joins, aggregation, HAVING)
**Role:** SQL practice case study

## Problem

A car dealership's order history sits across separate customer, order and vehicle tables. Answering ordinary commercial questions — which customers order the most, which models generate the most revenue, which individual orders are unusually large — means joining them correctly first, every time.

## Approach

Each query follows an explicit five-step method, written directly into the code's comments before any SQL is drafted: understand the question being asked, identify which tables hold the answer, map the relationship between them, choose the right join type, then adjust the query until the result actually answers the question.

Applied across three queries:
- `JOIN` + `COUNT(DISTINCT order_id)` + `GROUP BY` to get each customer's full name alongside their order count
- `INNER JOIN` + `SUM(sales_amount)` to roll up revenue and units sold by car, written both with named `GROUP BY` columns and with ordinal `GROUP BY 1, 2, 3` to show the same result two ways
- A combined query joining order date, car details and revenue, filtered with `HAVING SUM(sales_amount) > AVG(sales_amount)` to isolate only the orders performing above the dealership's average

## Findings

- Customer order counts and car-level revenue both aggregate correctly once the join direction and grouping columns are confirmed against the five-step method.
- The `HAVING` + `AVG` pattern is a reliable way to flag above-average orders without a separate query to calculate the average first.

## Recommendation

The five-step method (question → tables → relationship → join → adjust) is the actual transferable skill here — it applies to any new sales schema, not just this one, and is the habit worth carrying into a live analyst role.

---

*Full commented SQL is in this folder.*
