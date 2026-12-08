# VOIS Hub 2.0: Requirements (First Cut)

| Item | Value |
|---|---|
| Status | Draft for G1. Not approved until the user approves through `bi-orchestrator`. |
| Author role | `bi-architect` |
| Gate served | G1 (requirements and architecture) |
| Repository mode | PROJECT MODE (project-specific intake, design materials, and branch `feature/first-cut-dashboard`) |
| Inputs | `StartYourProject.txt`, `design-materials/design-taste.md`, `design-materials/dashboard-design.pptx` (through renders), `docs/architecture/visual-design-inventory.md` |
| Open questions | `docs/requirements/open-questions.md` |

This document records what the user has asked for. Where a requirement comes from the deck rather than from `StartYourProject.txt`, the source is given. Values that were not supplied are recorded as unresolved, not filled in.

---

## 1. Business outcome

| Item | Requirement | Source |
|---|---|---|
| Purpose | Single pane of glass for VOIS 360° performance, strategic KPIs, customer, growth, financial, service tower, and deal performance | StartYourProject |
| Decisions supported | Monitor performance against target, identify risks, compare business areas (centres, service lines, customers, deals), review strategic commentary | StartYourProject |
| Audience | VOIS leadership, pillar owners, service tower leaders, centre leaders, customer account teams, finance teams, sales teams, authorised report users | StartYourProject |
| Use | Executive and operational monitoring | StartYourProject |
| Business areas | Customer Centricity, Growth Mindset, Operating Model Simplicity, Be Unrivalled, Partnership Success (the five strategic pillars) | StartYourProject |
| Key outcome | An app-like Power BI report that matches the approved wireframe as closely as Power BI permits | StartYourProject, design-taste §13 |

### 1.1 Explicit user instruction for this scope (verbatim)

> "Its a requirement such that might be involving multiple bookmarks (complex) and slicers need to be alligned as the design and details, rest I need exactly how it looks in the design"

Consequences recorded as requirements:

- **R-UX-01** Visual fidelity to `dashboard-design.pptx` is a first-class acceptance criterion, governed by `design-taste.md` where it is explicit (CLAUDE.md design precedence).
- **R-UX-02** Slicer placement, size, label position, and alignment are first-class acceptance criteria.
- **R-UX-03** The user accepts a complex bookmark design where it is needed for fidelity. Complexity is not a reason to drop a designed interaction.

---

## 2. Scope

### 2.1 In scope for the first cut

| ID | Item |
|---|---|
| SC-01 | One Power BI Project (PBIP) with one semantic model (TMDL) and one report (PBIR) under `powerbi/` |
| SC-02 | The designed pages listed in §3, including all designed interaction states (bookmarks) and slicers |
| SC-03 | The global application shell (header, navigation, breadcrumb, user/access area, heading band, Last Refreshed, footer) |
| SC-04 | A star-schema semantic model that supports every designed visual (`docs/architecture/semantic-model.md`) |
| SC-05 | KPI measures for the KPI contracts in `docs/kpi-catalog/kpi-catalogue.md`, limited to contracts whose semantics are approved at G1 |
| SC-06 | Data loaded from schema-conformant files described by the data contract. For the first cut these are **synthetic** files, subject to user authorisation (Q-22) |
| SC-07 | Dynamic RLS on Area and Service scope with synthetic test personas, subject to Q-43 (see `docs/architecture/security-design.md`) |
| SC-08 | Theme JSON following `design-taste.md` |
| SC-09 | Validation and audit evidence per CLAUDE.md gates G2 to G6 |

### 2.2 Out of scope for the first cut ("Not yet required")

| Item | Reason |
|---|---|
| Connection to real enterprise sources | No source system named (`Data Source Type` is blank); `data/` is empty; real enterprise data must not be committed to this repository. Re-opens G1 (source strategy) when supplied. |
| Incremental refresh, DirectQuery, Direct Lake, composite models | Expected volume is small (see `docs/architecture/solution-architecture.md` §7). Not yet required. |
| Mobile layout | design-taste §12: separate phone layout only if required. Not requested. |
| Drill-through pages | No drill-through target is designed (Q-12). Recorded for a later increment. |
| Pages with no design: Exceptions Report, VOIS Story, Operating Model Simplicity / Be Unrivalled / Partnership Success section pages | Q-03. Navigation entries handled per ADR-009. |
| Deployment, workspace, gateway, scheduled refresh configuration | Requires the authorised enterprise environment |
| Object-level security | Not requested |

---

## 3. Page scope

Page IDs follow `docs/architecture/visual-design-inventory.md`. The full mapping, analytical purpose, and states are in `docs/architecture/solution-architecture.md` §3.

| ID | Page | Deck slides | StartYourProject page | Proposed status |
|---|---|---|---|---|
| P01 | Welcome / Access | 1 | Welcome / Access | In scope |
| P02 | Business Performance \| Key Metrics | 2, 27 (26 = nav state) | Not listed (Q-01) | In scope by default (Q-01) |
| P03 | 360° VOIS Scorecard \| Detailed View | 9 | 360° VOIS Scorecard | In scope |
| P04 | 360° VOIS Scorecard \| Time View | 3 | 360° VOIS Scorecard | In scope |
| P05 | Centre Level Analysis | 4, 5 | Centre Level Analysis | In scope |
| P06 | Horizon 2 KPIs | 6, 7, 8 | Horizon 2 KPIs | In scope (VOE content not designed, Q-50) |
| P07 | Service Tower Performance Levers | 10, 11, 12 | Service Tower Performance Levers | In scope |
| P08 | VOIS Goals | 13 (14 duplicate excluded) | VOIS Goals | In scope |
| P09 | Customer NPS | 15 (target), 16, 17 | Customer NPS | In scope |
| P10 | Service Tower Delivery | 18 | Not listed (Q-02) | Conditional on Q-02 |
| P11 | Revenue Metrics | 19 | Revenue Metrics | In scope |
| P12 | Sales Pipeline Metrics | 20 | Sales Pipeline Metrics | In scope |
| P13 | FTE & Non-FTE Based Revenue | 21, 22 | FTE & Non-FTE Based Revenue | In scope |
| P14 | New Deal View | 23, 24 | New Deal View | In scope |
| P15 | VOIS Penetration | 25 | VOIS Penetration | In scope |
| P16 | Help & Support | none | Help & Support | In scope, layout derived from shell (Q-04) |

StartYourProject counts 13 page *templates*. The deck has 15 designed layouts plus Help. Templates and pages are not one-to-one: design-taste template 3 covers both P03 and P04, and the slide 26 menu lists them as separate entries.

---

## 4. Functional requirements

| ID | Requirement | Source |
|---|---|---|
| FR-01 | Persistent top navigation on every analytical page, with section dropdown menus as designed on slide 26 | Deck slide 26, design-taste §9 |
| FR-02 | Breadcrumb on every analytical page | StartYourProject, deck |
| FR-03 | Page-level bookmark tabs for the view states listed in the bookmark register | StartYourProject, design-taste §9, inventory §4 |
| FR-04 | Slicers as designed, per the slicer register | StartYourProject, inventory §5 |
| FR-05 | Latest refresh date and time on applicable analytical pages | StartYourProject |
| FR-06 | Monthly and financial-year history for time views, trends, matrices, plan comparisons, and month-on-month performance | StartYourProject |
| FR-07 | Actual, Target, Variance, and month-on-month trend for scorecard KPIs | StartYourProject main KPIs |
| FR-08 | KPI status (On Track, Caution, Attention Needed) and status counts | StartYourProject main KPIs |
| FR-09 | Right-side commentary panels (Strategic Summary, Business Commentary, Deal Commentary, Strategic Comments) | StartYourProject, deck |
| FR-10 | KPI dictionary with KPI, Definition, Logic | Deck slide 5 |
| FR-11 | User greeting and access summary ("Access : Area - x \| Service - y") | StartYourProject P01, deck header |
| FR-12 | Data visibility restricted to the user's authorised Area and Service scope; "All" only where permitted | StartYourProject |
| FR-13 | One reset control per page restoring default slicers and default view tab | StartYourProject, design-taste §11 |
| FR-14 | Deliberate blank, zero, not-applicable, pending, future-period, and error states | StartYourProject, design-taste §6, deck slide 3 legend |
| FR-15 | "Powered by DAIS" placement where shown | StartYourProject |
| FR-16 | €M / % unit toggle on FTE & Non-FTE Based Revenue | StartYourProject slicer 8 |
| FR-17 | Help & Support page with report guidance, KPI definitions, navigation support, ownership, contacts | StartYourProject |

## 5. Non-functional requirements

| ID | Requirement | Status |
|---|---|---|
| NFR-01 | Canvas 2360 × 1090 px, no page scrolling | Confirmed (StartYourProject, design-taste §2) |
| NFR-02 | Segoe UI throughout, Calibri for commentary; only wireframe colours | Confirmed |
| NFR-03 | Accessibility per design-taste §10 (contrast 4.5:1, colour not sole cue, alt text, tab order, focus) | Confirmed |
| NFR-04 | Refresh frequency | Unresolved: "to be confirmed with source owners" (Q-44) |
| NFR-05 | Data volume | Unknown (StartYourProject). Architecture assumes small volume (solution-architecture §7) |
| NFR-06 | Interaction response-time targets | Not supplied. Not yet required; recorded as unresolved |
| NFR-07 | No credentials, real identity mappings, or confidential data in Git | Confirmed (CLAUDE.md) |
| NFR-08 | Synthetic data, if used, is clearly labelled synthetic in file names, metadata, and the report | Confirmed (StartYourProject, CLAUDE.md) |

---

## 6. Acceptance criteria

### 6.1 Visual fidelity (first-class)

| ID | Criterion | Evidence |
|---|---|---|
| AC-F01 | Every page canvas is exactly 2360 × 1090 px, Custom page size, no vertical scroll | PBIR page JSON |
| AC-F02 | Each designed page and each designed state matches its deck slide in composition, hierarchy, content, and placement. Tolerance follows design-taste: ±4 px small objects, ±8 px large containers, after the corrections listed in AC-F06 | Side-by-side screenshot comparison in `docs/visual-qa/current/` (Power BI Desktop or Service screenshot required; not available in this environment) |
| AC-F03 | Global shell regions match design-taste §2 coordinates on every analytical page and are identical across pages | PBIR position check script plus screenshots |
| AC-F04 | Every interaction state in the bookmark register (solution-architecture §3.5) is implemented; the selected tab is always in sync with the displayed group; inactive groups are fully hidden | Bookmark register test checklist, Desktop walk-through |
| AC-F05 | Slicers: within each page, filter-band slicers share one top edge, one height, one width class, and one label offset; across pages, the same slicer occupies the same position where the deck places it in the same position; toggle pairs sit at identical x positions across P06, P09, and P13; defaults match the slicer register | PBIR position check plus screenshots |
| AC-F06 | Every intentional deviation from the deck is listed in a deviation register with its reason: (a) Power BI cannot reproduce it (inventory §7.2), (b) design-taste overrides the deck, (c) an accessibility rule overrides the deck. No other deviations are accepted | Deviation register in the visual-design specification |
| AC-F07 | Only design-taste fonts and wireframe colours are used | Theme JSON and PBIR scan |
| AC-F08 | Reset restores default slicers and default view tab on every page that has them | Desktop walk-through |

### 6.2 Functional and data

| ID | Criterion | Evidence |
|---|---|---|
| AC-D01 | Every visual is bound to model fields or measures; no hard-coded numbers in visuals | PBIR scan |
| AC-D02 | Approved KPI measures return the expected values for the synthetic reconciliation scenarios defined by `dax-engineer` from the KPI catalogue | DAX test scenarios |
| AC-D03 | Pending, Not Applicable, No Data, and Future period states display as designed | DAX tests plus screenshots |
| AC-D04 | Last Refreshed shows the model refresh timestamp | Desktop |
| AC-D05 | RLS personas (security-design §8) see exactly the expected rows, including negative tests | RLS test evidence (Desktop "View as" or equivalent) |
| AC-D06 | No real identities, credentials, or confidential data in the repository | Secret and data scan |
| AC-D07 | Synthetic data is labelled synthetic in file names, the data contract, and a visible report marker until real data replaces it | File scan, screenshot |

### 6.3 Validation honesty

Power BI Desktop is not available in this development environment. AC-F02, AC-F04, AC-F08, AC-D04, and AC-D05 require Desktop or Service validation by the user or in an authorised environment. Until then they are recorded as "Unavailable in current environment", not as passed.

---

## 7. Data availability

| Item | Value |
|---|---|
| StartYourProject "Data Availability" | Real Data |
| StartYourProject "Data Source Type" | Blank |
| `data/` contents | `.gitkeep` only |
| Synthetic data | "No; use only for prototyping if real data or a required field is temporarily unavailable and clearly label it as synthetic" |

Real data is not available in the repository, and the source system is unknown. The first cut therefore needs synthetic data that conforms to the data contract. Under StartYourProject's own rule this is the "temporarily unavailable" case, but because it changes what the first cut is built on, the architect asks for explicit user authorisation (Q-22) rather than assuming it.
