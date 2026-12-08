# VOIS Hub 2.0: Solution Architecture (First Cut)

| Item | Value |
|---|---|
| Status | ARCHITECTURE STATUS: READY FOR USER APPROVAL (G1). Not approved. |
| Author role | `bi-architect` |
| Skills used | `bi-architecture`, `dimensional-modeling`, `kpi-semantic-design`, `power-bi-source-strategy`, `rls-security-design`, `power-bi-performance-architecture` |
| Companion artifacts | `../requirements/requirements.md`, `../requirements/open-questions.md`, `semantic-model.md`, `security-design.md`, `architecture-decisions.md`, `../kpi-catalog/kpi-catalogue.md`, `visual-design-inventory.md` (visual-designer input, unchanged) |

---

## 1. Summary

One Import-mode semantic model and one report, built as a PBIP project, delivering 15 designed pages plus Help & Support with an identical application shell. The model is a star schema with:

- one **metadata-driven KPI Result fact** that serves every scorecard page (P02 to P08, P10, P11), governed by a KPI dimension and a KPI Scorecard Layout table;
- six **domain facts** for NPS, revenue model, pipeline, deal status, deal financials, and penetration;
- one **commentary** text fact;
- conformed **Date**, **Service Line**, and **Customer** dimensions, plus Centre (with Area) for RLS.

Because no source data or source system exists yet, the first cut runs on **clearly labelled synthetic data** that conforms to a schema-level data contract (subject to user authorisation, Q-22). Swapping to real sources later is a source-strategy change that re-opens G1 for that concern only.

Visual fidelity and slicer alignment are first-class acceptance criteria. Interactions are allocated to bookmarks only where layouts change; data-only toggles use native slicers and field parameters. The deck's navigation flyouts are kept by default, which raises the bookmark count to about 92 to 98.

---

## 2. Scope

See `../requirements/requirements.md` §2 and §3. In short: P01 to P16 (P10 conditional on Q-02, P02 included by default per Q-01), synthetic data, dynamic RLS with synthetic personas, theme, and validation evidence. Real-source connection, incremental refresh, DirectQuery, drill-through pages, mobile layout, and undesigned sections are not yet required.

---

## 3. Report information architecture

> This section is the governing report information architecture for the first cut.

### 3.1 Audience and analytical journey

| Layer | Audience | Pages | Question answered |
|---|---|---|---|
| Entry | All authorised users | P01 | Who am I, what can I see, where do I start? |
| Executive overview | Leadership, pillar owners | P02, P03, P08 | How is VOIS performing against target across pillars? |
| Diagnostic | Pillar owners, centre and tower leaders | P04, P05, P06, P07, P10 | Where and since when is performance off track? Which centre, domain, or tower? |
| Domain deep-dive | Account, finance, sales teams | P09, P11 to P15 | What drives customer, revenue, pipeline, deal, and penetration outcomes? |
| Support | All users | P16 | What does a KPI mean, how do I navigate, who owns it? |

Within each page: navigation → heading and filters → summary KPIs → analysis → commentary (design-taste §1).

### 3.2 Navigation

| Top-nav section | Pages (menu order) | Notes |
|---|---|---|
| Home icon | P01 | |
| 360° VOIS Scorecard | P02 Business Performance, P03 Detailed View, P04 Time View, P05 Centre Level Analysis, P06 Horizon 2 KPIs ("CSM" in the deck menu), P07 Service Tower Performance Levers, P08 VOIS Goals | Slide 26 order; VOIS Goals appended (Q-03). "Exceptions Report" shown disabled (Q-03) |
| Customer Centricity | P09 Customer NPS, P10 Service Tower Delivery | P10 conditional on Q-02 |
| Growth Mindset | P11 Revenue Metrics, P12 Sales Pipeline Metrics, P13 FTE & Non-FTE Based Revenue, P14 New Deal View, P15 VOIS Penetration | |
| Operating Model Simplicity, Be Unrivalled, Partnership Success, VOIS Story | None designed | Disabled items, design-taste disabled state (Q-03) |
| Help & Support | P16 | |

Section dropdowns (ADR-009): click-to-open flyout per slide 26, using display-only, selected-visuals bookmarks (per page: three "open" and one "close"). The dimmed overlay is a full-canvas shape whose click closes the menu. The alternative (section click opens the first page, sub-page pill row in the heading band, no flyout bookmarks) is available if the user prefers maintainability.

### 3.3 Page inventory mapped to slides

Mechanisms: **BM** bookmark, **SL** native slicer, **FP** field parameter.

| ID | Page | Slides | Analytical purpose | design-taste template | States and mechanisms | Facts |
|---|---|---|---|---|---|---|
| P01 | Welcome / Access | 1 | Greeting, access scope, Start Here | 1 | Start Here → P02 (Q-05) | Security Access |
| P02 | Business Performance \| Key Metrics | 2, 27 (26 nav state) | Headline KPIs, talent table, focus-area commentary | 2 | Period tabs FY YTD / Q1–Q4 (SL) | KPI Result, Commentary |
| P03 | Detailed View | 9 | Pillar KPI tables with target and MoM, business commentary | 3 | Pillar tabs All + 5 (SL); Area, Service Line (SL) | KPI Result, Commentary |
| P04 | Time View | 3 | Monthly heatmap per pillar, trend class, data states | 3 | Pillar tabs (SL); Last 6 / 12 / All (SL) | KPI Result |
| P05 | Centre Level Analysis | 4, 5 | KPI vs target and VOIS overall across centres; KPI dictionary | 4 | Matrix / Dictionary (BM ×2); category tabs (SL) | KPI Result, KPI |
| P06 | Horizon 2 KPIs | 6, 7, 8 | CSM / VOE programme progress by domain and theme | 5 | Domain tabs (BM ×11); CSM / VOE toggle jumps to each set's first tab | KPI Result, Commentary |
| P07 | Service Tower Performance Levers | 10, 11, 12 | Tower drivers, trends, actions | 6 | Detailed / Trend / Commentary (BM ×3); Select KPI (SL) | KPI Result, Commentary |
| P08 | VOIS Goals | 13 (14 duplicate excluded) | Three-pillar goals and strategic comments | 7 | None | KPI Result, Commentary |
| P09 | Customer NPS | 15 (target), 16, 17 | Sentiment by service line, customer, time vs target | 8 | FY / Survey (BM ×2); matrix state Q-07; Key Metric (FP); Service Line, Customers (SL) | NPS Survey Result, KPI Result (target), Commentary |
| P10 | Service Tower Delivery | 18 | SLA compliance by service line and tower | none | Key Metric (FP); Service Line (SL) | KPI Result, Commentary |
| P11 | Revenue Metrics | 19 | Revenue, efficiency, growth vs target and plan | 9 | Key Metric (SL on KPI); Service Line, Customers (SL) | KPI Result, Commentary |
| P12 | Sales Pipeline Metrics | 20 | Pipeline scale, momentum, qualification, top deals | 10 | Key Metric (FP); Service Line, Customers (SL) | Pipeline Snapshot, Commentary |
| P13 | FTE & Non-FTE Based Revenue | 21, 22 | Revenue model × FTE basis vs target | 11 | €M / % (FP); By Service Line / By Customer (FP); Key Metric (FP); Service Line, Customers (SL) | Revenue Result, Commentary |
| P14 | New Deal View | 23, 24 | Deal RAG and financials vs business plan | 12 | Summary / Financial Overview (BM ×2); Month (SL); Deal (SL, Financial only) | Deal Status, Deal Financial Result, Commentary |
| P15 | VOIS Penetration | 25 | Share of wallet by function and paying entity | 13 | Show Filters (BM ×2); panel content Q-11 | Penetration Result, Commentary |
| P16 | Help & Support | none | Guidance, KPI definitions, ownership, contacts | derived | None | KPI |

Hidden: one report-page tooltip (KPI definition, target, actual, variance, period, status). No drill-through pages in the first cut (Q-12).

### 3.4 Interaction allocation rule (ADR-008)

| Mechanism | Use when | Reason |
|---|---|---|
| Bookmark | The set or layout of visuals changes | Only bookmarks show or hide visual groups |
| Native slicer | Only a data filter changes and the field exists | Native selected state, no bookmark upkeep |
| Field parameter | The measure or axis/row field changes in the same visual | One visual per region |

Binding bookmark rules for `visual-designer`:

1. View bookmarks use selected-visuals scope and display state only, except P06 domain tabs and P09 FY/Survey, which also capture the single filter they set. No view bookmark resets unrelated slicers.
2. Inactive groups are hidden completely.
3. The bookmark that shows a group also sets its tab's selected style.
4. Reset bookmarks restore the page default view and slicer defaults (§3.6).
5. Naming: `P<nn> | <Group> | <State>` (for example `P07 | View | Trend`, `P04 | Reset`, `P11 | Nav | Growth Mindset open`), grouped per page.

### 3.5 Bookmark register (architecture level)

| Inventory ID | Page | Bookmarks | Count |
|---|---|---|---:|
| I-09 | P05 | Matrix, Dictionary | 2 |
| I-12, I-13 | P06 | CSM, CAM, Sales, Solution Management, Pricing, CLM, VOE, Revenue Assurance, Cost & Delivery, Financial Transparency, Data Enablement | 11 |
| I-14 | P07 | Detailed, Trend, Commentary | 3 |
| I-16 | P09 | FY, Survey | 2 |
| I-17 | P09 | Matrix shown / hidden, only if Q-07 confirms a user-driven trigger | 0–2 |
| I-21 | P14 | Summary, Financial Overview | 2 |
| I-22 | P15 | Filters closed, open | 2 |
| I-23 | P02–P15 | Reset, one per page | 14 |
| I-02 | P02–P16 | Nav flyouts: three open + one close per page | 56–60 |
| **Total** | | | **about 92–98** with flyouts; **about 36–38** without |

Not bookmarks: P02 period tabs, P03/P04 pillar tabs, P04 time window, P05 category tabs, P07 Select KPI, P11 Key Metric, P13 unit and matrix-row toggles, all dropdowns.

### 3.6 Slicer register

| ID | Slicer | Field | Selection | Default | Sync group | Pages |
|---|---|---|---|---|---|---|
| S-01 | Key Metric | Page field parameter (P09, P10, P12, P13); KPI filtered by layout (P11) | Single | Deck values: Customer NPS, SLAs at Target, BAU Revenue, Unqualified Opportunities, Total Revenue | None | P09–P13 |
| S-02 | Service Line | Service Line[Service Line] (aggregate member hidden) | Multi + All | All | SG-ServiceLine | P03, P09–P13 |
| S-03 | Customers | Customer[Customer] (aggregate member hidden) | Multi + All | All | SG-Customer | P09, P11–P13 |
| S-04 | Area | Centre[Area] | Multi + All | All | SG-Area | P03 |
| S-05 | Month | Date[Month Label], published months | Single | Current reporting month | None (Q-14) | P14 |
| S-06 | Deal | Deal[Deal Name] | Single, forced | First deal by sort (Q-15) | None | P14 Financial |
| S-07 | Select KPI | KPI[KPI Name] in P07 layout | Single | First in layout | None | P07 Trend |
| S-08 | Pillar tabs | KPI[Pillar] | Single (P04); single + All (P03) | Customer Centricity; All | None | P03, P04 |
| S-09 | Period tabs | Period Selector | Single | FY YTD | None | P02 |
| S-10 | Time window | Time Window | Single | Last 6 Months | None | P04 |
| S-11 | Category tabs | KPI[KPI Category] | Single | Core KPIs | None | P05 |
| S-12 | Domain tabs, CSM / VOE | Bookmarks setting KPI[Domain] | Single | CSM | None | P06 |
| S-13 | FY / Survey | Bookmarks setting NPS Period Basis | Single | FY | None | P09 |
| S-14 | €M / % | Revenue Unit FP | Single | €M | None | P13 |
| S-15 | By Service Line / By Customer | Matrix Row Dimension FP | Single | By Service Line | None | P13 |
| S-16 | Show Filters | Bookmarks | Toggle | Off | None | P15 |

- Aggregate members are never slicer items; "All" means no selection, which measures resolve to the aggregate member.
- StartYourProject slicers absent from the deck (global Reporting Month, Centre, Domain outside P06, Year/FY outside P09) are not added as visible slicers, because the user asked for the design exactly. Their needs are met by the current-reporting-month default (Q-14), P05 centre columns, and the P09 basis toggle.

Slicer alignment rules (R-UX-02, AC-F05):

1. Filter-band dropdowns on a page share top edge, height, width, and label offset.
2. The rightmost filter-band slicer ends at the same x on every page, followed by the divider and Last Refreshed.
3. Two-state toggles have identical x and size on every page that has them (P06, P09, P13; P14 tabs as the wide variant).
4. Pill tab rows share one baseline and start at the content left edge (P03 to P07).
5. P14 Month uses one baseline in both states.
6. Sizes follow design-taste §9 (250 × 58 / 180 × 52, 12 px gap) unless the user rules that "aligned as the design" means deck dimensions (218 × 42 box plus label, about 23 px gap) (Q-47). Rules 1 to 5 apply either way.

### 3.7 Shell, metadata, and states

- Identical shell on P02 to P16 (header, navigation, user/access area, breadcrumb, icon tile, two-colour title, subtitle, Last Refreshed, footer with "Powered by DAIS").
- User/access area from Security Access for the signed-in user; no mapping → explicit "No access configured" state.
- Every data visual has deliberate no-data, Pending, Not Applicable, Future, missing-target, and synthetic-marker states.
- Commentary panels have an explicit empty state.
- Native visuals first. Deneb (P11 bullet, P14 RAG journey) and HTML Content Lite need approval (G-01); native fallbacks are the first-cut default.

---

## 4. Data-to-design gaps

The design shows content that no available data supports, because `data/` is empty. Each gap is closed by the data contract (`semantic-model.md` §5) plus a business answer.

| ID | Design element | Gap | Closed by | Blocking? |
|---|---|---|---|---|
| GAP-01 | Every number on every page | No data, no named source | Synthetic data per contract (Q-22); real source later (Q-21) | Blocks G2 start until Q-22 |
| GAP-02 | Status colours, counts, target bands | No directionality, tolerance, or status rule | KPI metadata (Q-24) and rule shape (Q-25) | Rule shape at G1; values before release |
| GAP-03 | Trend class pills (P04) | No rule | Q-26 | Blocks that pill only |
| GAP-04 | VOIS Overall column, "All" values | Unknown whether overall values are reported or computable | Explicit aggregate members (ADR-003), Q-31 | Contract assumption |
| GAP-05 | Centre columns, Area, Service, Service Tower names | Organisation hierarchy unknown, names inconsistent across slides | Q-17, Q-20 | Structural assumption at G1 |
| GAP-06 | Customer, OpCo, paying entity, function | Conformance unknown | Q-29, Q-30 | Structural assumption at G1 |
| GAP-07 | NPS values | Deck NPS contradicts its own counts | Standard formula (Q-33) | DAX for NPS |
| GAP-08 | Pipeline measures (Won YTD, Top Deals, New TCR, Growth %) | Undefined | Q-39 | Those cards only |
| GAP-09 | EBITDA %, deal RAG states, Overall RAG | Undefined, inconsistent colours | Q-16, Q-40 | Those elements only |
| GAP-10 | Penetration shares, period | Undefined | Q-41 | P15 DAX |
| GAP-11 | Commentary panels | No source, scope, or authoring process | Commentary contract (ADR-012), Q-42 | Synthetic text for first cut |
| GAP-12 | User name and access | No identity mapping | Synthetic Security Access (security-design) | RLS answers Q-43 |
| GAP-13 | Last Refreshed | No refresh process | Model refresh timestamp | Time zone Q-44 |
| GAP-14 | Horizon 2 VOE KPIs | Not designed (empty cards) | Q-50; empty state meanwhile | VOE content only |
| GAP-15 | Help & Support content | Not designed | Q-04 | P16 content only |
| GAP-16 | P02 Talent & Culture table and period tabs | Quarter semantics undefined | Q-51 | P02 period tabs |

### 4.1 Synthetic data decision

- **Needed:** yes. Without data no visual, state, or bookmark can be validated, and the user's fidelity criterion cannot be evidenced.
- **Authorised:** not yet. StartYourProject allows synthetic data "only for prototyping if real data or a required field is temporarily unavailable". The architect asks for explicit confirmation (Q-22) before any synthetic file is created.
- **Rules if authorised:** generated by a reproducible, seeded script under `scripts/`; written to `data/synthetic/synthetic_*.csv`; uses deck KPI names and structural members (pillars, domains, workstreams, months) as labels; uses generic customer and person names (Customer A to E, synthetic personas) unless the user authorises otherwise; covers every designed state; never treated as business rules; marked visibly in the report (AC-D07).

---

## 5. Model summary

Full design in `semantic-model.md`.

| Fact | Grain |
|---|---|
| KPI Result | One reported result of one KPI for one month for one scope (Centre or All, Service Line or All, Customer or All) |
| NPS Survey Result | Response counts of one survey wave for one customer and one service line |
| Revenue Result | One revenue amount for one month, service line, customer, revenue model × FTE basis, scenario |
| Pipeline Snapshot | One opportunity at one month-end snapshot |
| Deal Status | RAG of one status line (workstream or Overall) of one deal for one month |
| Deal Financial Result | One financial line amount for one deal, month, scenario |
| Penetration Result | Spend and FTEs for one function, paying entity, sourcing channel, period |
| Commentary | One commentary entry for one page context, comment type, month |

Conformed: Date, Service Line, Customer, Scenario, Deal. Exceptions: E-01 (bidirectional KPI ↔ Layout), E-02 (aggregate members), E-03 (Overall status line).

---

## 6. Source and refresh architecture

| Subject | Authoritative source | Technology | Key | History | Concern |
|---|---|---|---|---|---|
| All subjects | Unknown (Q-21) | First cut: synthetic CSV files under `data/synthetic/` | Per data contract | Synthetic FY22 to current FY (Q-45) | Real data must stay out of Git |
| Security Access | Unknown governed source (Q-43) | Synthetic CSV | UPN | n/a | Real mappings never in Git |

| Table or subject | Storage mode | Rationale | Risk |
|---|---|---|---|
| All tables | Import | Small expected volume; monthly cadence; no freshness requirement beyond refresh display; full DAX and RLS support | None material |

Refresh design:

- Freshness: monthly business cadence; refresh frequency to be confirmed with source owners (Q-44). Not yet required for the first cut.
- Last Refreshed = semantic-model refresh completion time, captured in Power Query as UTC at refresh and shown in a business time zone to be confirmed (Q-44). The design shows "15 Sep 2026 | 10:30 AM"; the format follows the deck.
- History: monthly and fiscal-year history (StartYourProject). Depth to be confirmed (Q-45).
- Incremental refresh: not required at this volume.
- Gateway: depends on the real source; not applicable to local files in development.
- Parameters: `DataRootPath` only. No credentials, no personal paths.
- Folding: not applicable to CSV. Re-evaluated when real sources are named.
- Failure handling: refresh fails visibly on schema drift or contract violations (semantic-model §5.4). No silent reshaping.

---

## 7. Performance architecture

| Context | Estimate (synthetic; real volume unknown) |
|---|---|
| KPI Result | About 110 KPIs × 60 months × up to about 30 scope combinations ≈ 200k rows at most |
| Pipeline Snapshot | Thousands of opportunities × 60 snapshots ≈ low hundreds of thousands of rows |
| Others | Thousands of rows |
| Users | Unknown; executive audience |

| Risk | Area | Severity | Evidence | Recommendation |
|---|---|---|---|---|
| PR-01 | Many data-bound visuals per page (KPI grids, dense card groups on P13, multi-callout strips) | Medium | Inventory §7.4 | Prefer multi-callout new Card visuals over one card per value; shell built from shapes and buttons (no queries) |
| PR-02 | Metadata-driven status measures evaluated per matrix cell (P04, P05) | Medium | Generic SWITCH over KPI attributes | `dax-engineer` keeps the per-cell path simple; validate with DAX Studio or Performance Analyzer when available |
| PR-03 | About 95 bookmarks | Medium (maintainability) | §3.5 | Naming convention, per-page groups, bookmark register as G4 evidence |
| PR-04 | Hidden visuals in bookmark states | Low | | Fully hidden groups do not render; keep hidden groups minimal |
| PR-05 | Opportunity Name and ID cardinality | Low | | Keep in fact (degenerate); needed for Top 10 |
| PR-06 | Response-time targets | Unresolved | Not supplied | Not yet required; record measured timings as information |

---

## 8. Security stance

RLS is **required** (StartYourProject: "Access must respect the user's authorised Area and Service scope, with All access shown only where permitted"). Design in `security-design.md`. Summary: dynamic RLS on Centre[Area] and Service Line[Service] from a Security Access mapping, default deny, synthetic personas only in Git. Several behaviours need business answers (Q-43), so they are listed as open rather than assumed.

---

## 9. Acceptance criteria

`../requirements/requirements.md` §6 (fidelity AC-F01 to AC-F08, data AC-D01 to AC-D07, validation honesty).

---

## 10. Implementation handoff outline (after G1 approval only)

HANDOFF STATUS: WAITING FOR G1 APPROVAL. Nothing below may start before `bi-orchestrator` records user approval.

| Order | Agent | Scope | Depends on |
|---|---|---|---|
| 1 | `data-modeler` | Synthetic data script and files (if Q-22 = yes); PBIP scaffold; Power Query; TMDL tables, relationships, aggregate members, Date with fiscal attributes, helper tables, Security Access and RLS roles | G1 approval; Q-22; Q-23 |
| 2a | `dax-engineer` | Measures for contracts approved at G1; dynamic format strings; status, data-state, and RAG label/colour-token measures; field parameters; RLS display-name measure; test scenarios | G2 model stable |
| 2b | `visual-designer` (in parallel with 2a) | Visual-design specification, deviation register, theme JSON, shell and navigation design, bookmark register detail | G1 approval |
| 3 | `visual-designer` | PBIR pages, bookmarks, slicers, sync groups | Required fields and measures exist |
| 4 | `bi-auditor` | Audit against this architecture and the exceptions list | Implementation |
| 5 | `pr-reviewer`, then `doc-writer` | Review; data dictionary and user guide at milestone | Audit |

Architectural invariants (all agents): fact grains; relationship directions and the three exceptions; aggregate-member semantics; KPI contract semantics; bookmark/slicer/field-parameter allocation; slicer field bindings and sync groups; Import mode and `DataRootPath`; RLS default deny and filter path; synthetic labelling. Changing any of these returns through `bi-orchestrator` to `bi-architect`.
