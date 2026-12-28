# Aurora Threads: Catching a Tripled Dataset Before It Reached a Recruiter

**Tools:** Power BI, Power Query
**Role:** Independent practice project

## Problem

A small boutique dataset (31 sales across 3 stores) looked fine at a glance in Power BI, but the headline numbers didn't survive a second look: Total Quantity Sold read 264 and Total Revenue read £83K, both well above what the raw 31-row source file actually supports.

## Approach

Rather than trust the dashboard's own totals, I pulled the underlying table into Power Query and checked row counts against the original source file. The source had 31 genuine sales rows; the model was loading 93, exactly three copies of each. I removed the duplicates in Power Query, confirmed the Revenue measure's logic against what the data dictionary said each field meant (Sales Amount was per item, not per sale, so the original formula was correct once the row count was fixed), republished the report, and re-exported a clean dashboard.

## Finding

![Aurora Threads Boutique Dashboard, corrected](assets/aurora-threads-overview.png)

Every number on the original dashboard was inflated by the same triple-counted rows: Total Quantity Sold corrected from 264 to 257, and Total Revenue from £83K to £96K. The true and inflated totals happen to look similar here mostly by coincidence; a cleaner way to put it is that every downstream total (by gender, by product, by payment type) was being computed on data that didn't exist. Catching this mattered more than the specific numbers: a recruiter checking Store A's "264 items sold" against a glance at the source would have found the same mismatch in about thirty seconds.

## Recommendation

I'd check a dashboard's headline totals against its source row count before trusting anything built on top of it, especially for a file that's been reloaded or re-exported more than once. It's a five-minute check that would have caught this immediately.

---

*Corrected dashboard screenshot above. [`Aurora_Threads_Dataset_Raw.xlsx`](Aurora_Threads_Dataset_Raw.xlsx) is the original source file described above, 93 rows that are 31 genuine sales tripled; it's included as-is so the duplication is checkable rather than just described. The corrected [Power BI file](Aurora_Threads_Dashboard.pbix) is also in this folder.*
