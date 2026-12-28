# Grand Stay Hotel: Bookings, Pricing and Reconciliation

**Tools:** PostgreSQL, SQL (joins, window functions, date functions)
**Role:** Independent capstone project (10Alytics Data Analytics programme)

## Problem

A hotel group's data is split across four tables (bookings, rooms, guests and payments), with no single view answering the questions a revenue manager actually asks day to day: which rooms earn the most, which guests never come back, which booking channels are busiest, and whether every payment actually matches a booking.

## Approach

Working across the four linked tables, each question was solved with a different join or window-function technique rather than one general-purpose query:

- `RANK()` and `DENSE_RANK()`, including `PARTITION BY room_type`, to build pricing tiers both overall and within each room category
- `CASE` statements to classify corporate clients by city and star rating
- `GROUP BY` with `HAVING` to filter booking channels by volume
- `TO_CHAR` to roll bookings up into monthly check-in counts
- Date-difference logic for average lead time by channel and for hotel age
- All four join types used deliberately for different reconciliation questions: `INNER JOIN` for the top-10 priciest rooms against hotel names, `LEFT JOIN` for guests who have never booked, `RIGHT JOIN` for rooms that have never been booked, and `FULL OUTER JOIN` to reconcile payments against bookings in both directions

## Findings

- The top 10 priciest rooms and their pricing tier (overall and within room type) were identified and ranked.
- Corporate-client segments were isolated by combining city and star-rating rules in a single `CASE` statement.
- Channel-level booking volume, average lead time, and completed-booking revenue and stay length were compared side by side.
- The `FULL OUTER JOIN` reconciliation surfaced two distinct gaps a single-table report would have missed entirely: bookings with no matching payment, and payments with no matching booking.

## Recommendation

I'd suggest running the payments-to-bookings `FULL OUTER JOIN` as a standing monthly check rather than a one-off query: it looks like a low-cost way to catch a billing mismatch before it reaches a guest or an auditor, and the join itself only needs writing once.

---

*Full commented [SQL](grand_stay_hotel_queries.sql) is in this folder, including the original step-by-step reasoning behind each query, alongside the [database backup](Grand_Stay_Hotel_Dataset.backup) it runs against.*
