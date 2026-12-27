# Northern Flags — GA4 Channel Performance: Cleaning and Dashboard

**Tools:** Excel (LET, IFS, structured references) · GA4
**Role:** Marketing Executive, FaberExposize UK (agency of record for Northern Flags Ltd)

## Problem

Northern Flags Ltd needed a trustworthy channel-performance view built from a raw GA4 export of roughly 41,000 sessions — but the export itself couldn't be trusted as-is. The same "Engaged Session" status was recorded eight different ways across rows (`0`, `FALSE`, `N`, `No` for not engaged; `1`, `TRUE`, `Y`, `Yes` for engaged), a stray header row had been baked into the data as a literal text row rather than a real header, and there was no record of what had been changed or why — which meant no one could tell whether a channel's numbers were real or an artefact of messy data.

## Approach

Cleaned column by column rather than patching symptoms individually:

- Standardised every inconsistent field (e.g. Engaged Session) into one clean category using `LET` to trim and normalise the raw value once, then `IFS` to map every known variant to a single "Engaged" / "Not Engaged" / "Other" output
- Identified and removed the embedded header row sitting inside the data as literal text values rather than a real header
- Resolved duplicate Session IDs
- Logged every transformation in a dedicated **Cleaning Log**, defined every field in a **Data Dictionary**, and recorded judgment calls in **Audit Notes** — so the cleaning is auditable, not just done
- Built a dashboard on top of the cleaned data for ongoing channel reporting

## Findings

The raw export could not have gone straight into a dashboard: inconsistent encodings for the same value are invisible inside a pivot table or chart until totals stop reconciling with the platform's own reported numbers, and the embedded header row would have been silently counted as a data row in any aggregate built on top of it.

## Recommendation

Any GA4 export destined for a recurring dashboard should go through a standing cleaning and validation step first — encoding inconsistencies and structural artefacts like this are cheap to catch before they reach a dashboard, and expensive to catch after a stakeholder questions the numbers.

---

*Cleaning log, data dictionary, audit notes and the finished dashboard are in this folder.*
