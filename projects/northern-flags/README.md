# Northern Flags: GA4 Channel Performance, Cleaning and Website Dashboard

**Tools:** Excel (LET, IFS, structured references), Power BI, GA4
**Role:** Marketing Executive, FaberExposize UK (agency of record for Northern Flags Ltd)

## Problem

Northern Flags Ltd needed a trustworthy view of 2025 website performance to help decide whether to keep the current site or invest in a rebuild, but the raw GA4 export of roughly 41,000 sessions couldn't be trusted as-is. The same "Engaged Session" status was recorded eight different ways across rows (`0`, `FALSE`, `N`, `No` for not engaged; `1`, `TRUE`, `Y`, `Yes` for engaged), a stray header row had been baked into the data as a literal text row, and there was no record of what had been changed or why.

## Approach

I cleaned the export column by column rather than patching symptoms individually: standardising inconsistent fields with `LET` and `IFS`, removing the embedded header row, resolving duplicate session IDs, and logging every change in a Cleaning Log, Data Dictionary and Audit Notes, so the cleaning could be checked rather than just trusted. On top of the cleaned data, I built a three-page Power BI dashboard (Overview, Where We Lose People, Channels & Markets) to answer the underlying business question directly.

## Findings

![Northern Flags Website Performance 2025 Overview](assets/northern-flags-overview.png)

- **£2.68M revenue from 41K sessions**, at a 17.41% conversion rate and £64.62 revenue per session.
- **A single extra page visit changes everything**: one-page sessions convert at just 5%, while sessions with two or more pages convert at 63%: the first click after landing looks like the moment that matters most.
- **Mobile falls behind at every step**: 22.09% engagement and 13.40% conversion, against 28.54% and 18.04% on desktop, despite making up a meaningful share of sessions.
- **Chrome brings 81% of sessions but converts worse than smaller browsers** like Edge and Firefox, which is worth a look given how much traffic rides on it.
- Revenue is concentrated in the **UK (£1,089K) and a handful of other markets** (Germany, the US, China, Ireland), with the "Catalogue – Outdoor" landing pages pulling in the most revenue by category.

## Recommendation

Given how much conversion improves after a second page view, I'd look first at what's stopping people getting there: a slow load, an unclear next step, or a landing page that doesn't invite further browsing. I'd also treat the mobile gap as worth investigating before any decision on a full rebuild, since it affects a real share of sessions and the cause isn't obvious from this data alone. I don't think this dashboard settles the "keep vs rebuild" question on its own, but it narrows down where the actual problem is likely to be.

---

*Dashboard screenshot above. The [cleaning log, data dictionary, cleaned data and Excel pivot dashboard](Northern_Flags_GA4_Cleaning_and_Dashboard.xlsx) are one workbook, as tabs, in this folder, alongside the [Power BI file](Website_Performance_Northern_Flags_Ltd_2025.pbix) the screenshot above is taken from.*
