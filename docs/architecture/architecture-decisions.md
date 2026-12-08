# VOIS Hub 2.0: Architecture Decision Records

All ADRs below have status **Proposed** until the user approves G1 through `bi-orchestrator`.

---

## ADR-001: One semantic model and one report for all pages

### Context
Fifteen designed pages share the same pillars, KPIs, service lines, customers, dates, RLS scope, and shell.
### Decision
One Import semantic model and one PBIR report in one PBIP project.
### Alternatives
Separate models per section (scorecard, growth, customer); a shared model with thin reports per section.
### Rationale
Conformed dimensions and RLS are defined once; a cross-page navigation shell, sync groups, and bookmarks need one report; volume is small.
### Consequences
A larger single report (about 16 pages, about 95 bookmarks). Splitting into thin reports later is possible without changing the model.
### Status
Proposed

---

## ADR-002: Metadata-driven KPI Result fact for scorecard pages, plus domain facts

### Context
Pages P02 to P08, P10, and P11 show about 110 KPIs as rows with mixed units, target, variance, MoM, and status. Domain pages need structures that a generic KPI row cannot hold (NPS counts, revenue models, opportunities, deal RAG, spend by channel).
### Decision
One KPI Result fact (KPI × month × scope) governed by a KPI dimension with metadata (unit, directionality, aggregation rule, tolerance, definition) and a KPI Scorecard Layout table. Separate domain facts for NPS, revenue, pipeline, deal status, deal financials, and penetration.
### Alternatives
One wide fact per pillar with one column per KPI (hundreds of columns, a measure per KPI); one measure per KPI over domain facts only (no source for most scorecard KPIs).
### Rationale
Generic measures written once; per-KPI behaviour is governed data rather than hand-written DAX; adding a KPI is a data change.
### Consequences
KPI metadata becomes a governed business artifact. Some KPIs exist in both KPI Result and a domain fact (Customer NPS, revenue lines); authority and reconciliation are required (Q-34).
### Status
Proposed

---

## ADR-003: Reported overall values stored against explicit aggregate members

### Context
Most scorecard KPIs are ratios, scores, or surveys and are not additive across centres, service lines, or customers. The deck shows "VOIS Overall" as its own column.
### Decision
Dimensions Centre, Service Line, and Customer carry an aggregate member (All Centres / VOIS Overall, All Service Lines, All Customers). KPI Result stores reported overall values against these members. Measures select the matching row and never sum across members. Optional numerator and denominator columns allow recomputation for `Ratio of components` KPIs.
### Alternatives
Compute all overall values from components (needs component data for every KPI, which the source may not have); store overall values in a separate fact (duplicates the KPI fact and complicates measures).
### Rationale
Preserves the business-reported overall value; keeps one fact grain.
### Consequences
Exception E-02: visuals must hide aggregate members; RLS interacts with them (Q-43b); multi-select of specific members needs a rule (Q-31).
### Status
Proposed

---

## ADR-004: KPI Scorecard Layout with a bidirectional relationship to KPI

### Context
Each scorecard page shows a different KPI subset in a different order.
### Decision
A KPI Scorecard Layout table (one row per KPI per scorecard), related many-to-one to KPI with bidirectional filtering (exception E-01).
### Alternatives
Boolean membership columns on KPI (no per-page order, column growth); visual-level filters per page (business configuration hidden in the report); TREATAS in every measure.
### Rationale
Membership and order become governed data; filter propagation stays simple.
### Consequences
One bidirectional relationship on a leaf table, not on any RLS path. Per-page ordering needs an implementation technique, because sort-by-column cannot vary by page.
### Status
Proposed

---

## ADR-005: KPI status, target band, and data states driven by governed metadata

### Context
Status colours appear on almost every page. The deck implies lower-is-better KPIs but defines no rules.
### Decision
A generic status rule (meet or beat target in the KPI's direction = On Track; miss within tolerance = Caution; else Attention Needed), with directionality and tolerance supplied per KPI by the business. Data states come from the source `data_status` and from the reporting-month position.
### Alternatives
Per-KPI hand-written thresholds in DAX; colour rules in visuals.
### Rationale
No business rule is invented in DAX; values are auditable data.
### Consequences
The rule shape needs user confirmation (Q-25). Status values are synthetic until the business supplies metadata (Q-24), and cannot be released until then.
### Status
Proposed

---

## ADR-006: Import mode, file-based contract, single folder parameter

### Context
No source system is named; volume is unknown but plausibly small; the cadence is monthly.
### Decision
Import mode for all tables. Sources read from CSV files per the data contract through one `DataRootPath` parameter.
### Alternatives
DirectQuery (no source, no freshness need); composite (no benefit).
### Rationale
Import satisfies every stated requirement and supports RLS, field parameters, and full DAX.
### Consequences
Connecting real sources is a source-strategy change that re-opens G1 for that concern only. The contract is the integration interface.
### Status
Proposed

---

## ADR-007: Synthetic data for the first cut

### Context
`data/` is empty, and real enterprise data must not be committed. Fidelity, states, and bookmarks cannot be validated without data.
### Decision
If authorised (Q-22): a seeded, reproducible generator under `scripts/` writes `data/synthetic/synthetic_*.csv`, covering every designed state. Clearly labelled; visible marker in the report.
### Alternatives
Wait for real data (blocks the first cut); hand-typed placeholders in visuals (violates AC-D01).
### Rationale
StartYourProject allows synthetic data for prototyping when real data is unavailable.
### Consequences
Synthetic values are never business rules. KPI metadata is synthetic and flagged.
### Status
Proposed (requires explicit user authorisation)

---

## ADR-008: Interaction allocation: bookmarks only for layout changes

### Context
The user accepts complex bookmarks but requires exact look and aligned slicers.
### Decision
Bookmarks where the visual set or layout changes (P05, P06, P07, P09, P14, P15, resets, nav flyouts). Native slicers for data-only tabs and dropdowns. Field parameters for measure and axis switches.
### Alternatives
Bookmarks for everything (about 130+, fragile); slicers for everything (cannot reproduce layout changes).
### Rationale
Every designed state is reproduced; native selected states cannot drift; fewer bookmarks to maintain.
### Consequences
P06 uses one bookmark per domain tab (11) so that tab state and layout stay in sync.
### Status
Proposed

---

## ADR-009: Keep the slide 26 navigation flyouts (click-to-open)

### Context
Slide 26 shows section dropdown menus. Power BI bookmarks are per page, so a flyout on every page needs its own bookmarks.
### Decision
Default: implement the flyouts with per-page display-only bookmarks (three open plus one close per page, 56 to 60 in total). Undesigned sections and "Exceptions Report" appear disabled.
### Alternatives
Sub-page pill row with no flyouts (about 60 fewer bookmarks, deviates from slide 26).
### Rationale
The user's instruction prioritises exact look and accepts bookmark complexity.
### Consequences
Higher maintenance; every new page needs four nav bookmarks. The user may choose the alternative at G1 (Q-48).
### Status
Proposed

---

## ADR-010: Dynamic RLS on Area and Service with default deny

### Context
StartYourProject requires Area and Service scoped access.
### Decision
One dynamic role filtering Centre[Area] and Service Line[Service] from a disconnected Security Access mapping. Default deny. Synthetic personas only in Git.
### Alternatives
Static roles per area (does not scale); bridge with bidirectional filtering (ambiguity risk).
### Rationale
No bidirectional security paths; multi-entity access supported.
### Consequences
Facts without Centre or Service Line keys are not filtered. Their intended behaviour is open (Q-43c); release is blocked until answered.
### Status
Proposed

---

## ADR-011: Fiscal year April to March

### Context
The deck shows "FY27 YTD" alongside Jul-26 to Sep-26 data.
### Decision
Proposed fiscal year April to March, labelled by end year.
### Alternatives
Calendar year; another start month.
### Rationale
Consistent with the deck only. Not a confirmed business rule.
### Consequences
YTD, quarters, and FY labels depend on it. Needs confirmation (Q-23) before DAX.
### Status
Proposed (confirmation required)

---

## ADR-012: Commentary as a governed text fact, related to Date and Deal only

### Context
Commentary panels appear on most pages; there is no source.
### Decision
Commentary fact keyed by month, page context, context member, comment type, and optional deal. Related to Date and Deal only. Pillar, domain, tower, and service-line context are attributes filtered by page and bookmark state, not by Service Line or Customer slicers.
### Alternatives
Relate commentary to Service Line and Customer (overall comments would disappear when a slicer is used).
### Rationale
Keeps strategic commentary stable while users slice data, matching "keep the right-side commentary panel visually stable" (design-taste §1).
### Consequences
Commentary is not RLS-filtered unless Q-43c decides otherwise. Authoring source is open (Q-42).
### Status
Proposed

---

## ADR-013: Native visuals first

### Context
Some deck elements (bullet chart, RAG journey, styled commentary) are hard to reproduce natively.
### Decision
Native visuals by default. Deneb only for the P11 bullet and P14 RAG journey, HTML Content Lite only for commentary or dense cards, both only after approval (G-01). Native fallbacks are mandatory.
### Alternatives
Custom visuals by default.
### Rationale
Governance status unknown; native fallbacks exist for every element.
### Consequences
Some fidelity gaps until G-01 is approved; recorded in the deviation register.
### Status
Proposed
