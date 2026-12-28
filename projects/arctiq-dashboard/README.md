# Arctiq Media Co.: Marketing Performance Dashboard

**Tools:** Tableau Public
**Role:** Data Analyst training project (rebuilt to a set specification)

**Live dashboard:** https://public.tableau.com/app/profile/michael.djanie/viz/Arctiq_Marketing_Performance_Dashboard/Overview

## Problem

Arctiq Media Co. (a training dataset modelling a marketing agency serving six clients across 13 countries) needed its performance data turned into something a manager could actually use in a meeting, not just a chart, but a dashboard with headline KPIs, the ability to filter by year, channel, client and HQ country, and a clear path from traffic through to conversion.

## Approach

Built in Tableau Public across two linked tabs, Overview and Analytics:

- Five KPI cards with year-on-year deltas: Total Revenue, Ad Spend, ROI, Conversions, and CPA
- A conversion funnel (Impressions → Clicks → Leads → Conversions)
- A channel-level ROI breakdown (Email, Google Ads, Instagram, Facebook, SMS)
- A client-level revenue, conversion-vs-target, and ROI breakdown across six clients
- Cross-filtering by year, channel name, client name and HQ country, with navigation between tabs

## Findings

![Arctiq Marketing Performance Overview](assets/arctiq-overview.png)

The blended, headline numbers look healthy (Total Revenue 338,080, ROI 32.6% at +385% vs prior year, Conversions 13,526 at +51.2%), but that average hides a real split underneath it:

- **Email is the only channel with a positive ROI.** Google Ads, Instagram, Facebook and SMS all show negative ROI, ranging from -40% (Google Ads) down to -92% (SMS).
- **CPA fell 17.8%** even as ad spend rose 24.2%, which means the efficiency gain is being driven almost entirely by the one strong channel, not by spend overall becoming more efficient.
- Revenue by country is heavily concentrated at the top: Australia alone generates more than any other single market, with a long tail of smaller markets (Italy, Spain, India) contributing comparatively little.

## Recommendation

I'd treat the blended ROI with some caution here, since it's masking a fairly clear split underneath. My instinct would be to shift budget toward Email and ask the other four channels to justify their spend individually, rather than letting the strong average carry them.

---

*Dashboard screenshot above; the live, interactive version is linked at the top of this file. The [Tableau workbook](Arctiq_Marketing_Performance_Dashboard.twbx) is also in this folder.*
