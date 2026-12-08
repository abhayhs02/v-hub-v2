# VOIS Hub 2.0: Semantic Model Architecture and Data Contract

| Item | Value |
|---|---|
| Status | Proposed for G1. Not approved. |
| Author role | `bi-architect` |
| Skills used | `dimensional-modeling`, `power-bi-source-strategy`, `power-bi-performance-architecture` |
| Related | `solution-architecture.md`, `architecture-decisions.md`, `security-design.md`, `../kpi-catalog/kpi-catalogue.md` |

The model is designed from business processes, not from the visuals. The deck was used to confirm that every designed visual has a governed source. Where the deck implies a business rule, it is recorded as a question, not as a rule.

Table and column names below are the proposed business-readable model names. The `data-modeler` may adjust spelling to repository conventions but must not change grain, keys, or relationships without returning through `bi-orchestrator`.

---

## 1. Business processes

| # | Analytical process | Pages served | Fact |
|---|---|---|---|
| BP-1 | Monthly KPI scorecard reporting (reported actual and target per KPI, month, and organisational scope) | P02, P03, P04, P05, P06, P07, P08, P10, P11 | KPI Result |
| BP-2 | Customer NPS survey results | P09 | NPS Survey Result |
| BP-3 | Revenue by revenue model and FTE basis | P13 | Revenue Result |
| BP-4 | Sales pipeline (opportunities at month end) | P12 | Pipeline Snapshot |
| BP-5 | New deal governance status (RAG per status line) | P14 | Deal Status |
| BP-6 | New deal financial performance against business plan | P14 | Deal Financial Result |
| BP-7 | Spend and FTE share by sourcing channel (penetration) | P15 | Penetration Result |
| BP-8 | Strategic and deal commentary | P02, P03, P06 to P15 | Commentary |

These processes have different grains and are kept in separate facts. They share conformed Date, Service Line, and Customer dimensions where the meaning is the same.

---

## 2. Fact design

| Fact | Grain ("One row represents...") | Type | Additivity | Purpose |
|---|---|---|---|---|
| KPI Result | One reported result of one KPI for one month for one organisational scope (one Centre or the All Centres member, one Service Line or the All Service Lines member, one Customer or the All Customers member) | Periodic snapshot (monthly) | Actual and Target are non-additive across KPIs and across scope members. Additivity over time and scope is governed per KPI by `KPI[Aggregation Rule]` | Generic, metadata-driven scorecard |
| NPS Survey Result | The response counts of one survey wave for one customer and one service line | Periodic snapshot (per survey wave) | Counts fully additive; NPS and rates recomputed from counts | Customer NPS page |
| Revenue Result | One revenue amount for one month, one service line, one customer, one revenue model and FTE basis combination, and one scenario | Transaction-style monthly summary | Fully additive within a scenario; never add across scenarios | FTE & Non-FTE Based Revenue |
| Pipeline Snapshot | One opportunity as at one month-end snapshot | Periodic snapshot | Additive across opportunities within one snapshot; semi-additive over time (never sum across snapshots) | Sales Pipeline Metrics |
| Deal Status | The RAG status of one status line (one workstream, or the deal's Overall line) of one deal for one month | Periodic snapshot (categorical, factless-style) | Not aggregatable; categorical status | New Deal Summary, Workstream Status, RAG journey, Overall Status |
| Deal Financial Result | One financial line amount for one deal, one month, and one scenario | Monthly summary | Additive over months within a scenario (MTD and YTD); ratios recomputed | New Deal Financial Overview |
| Penetration Result | Spend amount and FTE count for one function, one paying entity, one sourcing channel, and one period | Periodic snapshot | Amounts additive; shares recomputed | VOIS Penetration |
| Commentary | One commentary entry for one page context, one comment type, and one month | Factless text fact | Not aggregatable | Commentary panels |

Design notes:

- **KPI Result scope members (ADR-003).** Scorecard KPIs such as Employee Engagement %, NPS, and SLA at Target % cannot be summed across centres. The deck shows "VOIS Overall" as its own column (slide 4). The proposed contract therefore stores the reported overall value as a row against explicit aggregate members (All Centres, All Service Lines, All Customers). Measures never sum across scope members; they select the row matching the current filter context. Where the source provides numerator and denominator components instead, the optional component columns allow recomputation (`Aggregation Rule = Ratio of components`). Q-31 asks which applies per KPI.
- **Deal Status Overall line.** The deck shows "Overall RAG" as a row in the same matrix as the workstreams (slide 23). Overall is modelled as a status line of the same kind (one RAG assessment per line per deal per month), flagged `Is Overall Line`. This keeps one homogeneous grain and avoids a second fact. If Overall is derived from workstreams by a rule rather than reported, the rule is a KPI semantic (Q-40).
- **NPS target.** The NPS matrix colours cells "against the applicable target" (slide 15). Targets come from `KPI Result[Target Value]` for the KPI "Customer NPS" at the matching Service Line, Customer, and month, joined through conformed dimensions. Which level carries the target is Q-32.

---

## 3. Dimension design

| Dimension | Business concept | Key | Conformed | Used by | Purpose |
|---|---|---|---|---|---|
| Date | Calendar day with month and fiscal attributes | Date (date) | Yes | All facts | Time slicing, FY, quarters, month labels, time windows |
| KPI | One governed KPI | KPI Key (surrogate); KPI Code (business key) | n/a | KPI Result | KPI taxonomy and governed metadata (unit, directionality, aggregation, definition) |
| KPI Scorecard Layout | One placement of one KPI on one scorecard view | Scorecard Layout Key | n/a | Filters KPI (bidirectional, ADR-004) | Which KPIs appear on which scorecard page, in which group and order |
| Centre | One VOIS delivery centre (country), with its Area | Centre Key; Centre Code | Yes (where facts carry centre) | KPI Result | Centre analysis, Area RLS (pending Q-20) |
| Service Line | One VOIS service line, with its parent Service and tower label | Service Line Key; Service Line Code | Yes | KPI Result, NPS Survey Result, Revenue Result, Pipeline Snapshot | Service line analysis, Service RLS (pending Q-17) |
| Customer | One customer / operating company (OpCo), also used as paying entity if confirmed | Customer Key; Customer Code | Yes (pending Q-30) | KPI Result, NPS Survey Result, Revenue Result, Pipeline Snapshot, Penetration Result | Customer analysis |
| Survey | One NPS survey wave | Survey Key | No | NPS Survey Result | FY / Survey reporting basis |
| Revenue Classification | One revenue model and FTE basis combination (junk dimension) | Revenue Classification Key | No | Revenue Result | Revenue model rows, FTE / Non-FTE split |
| Scenario | Actual, Target, Business Plan (pending Q-37) | Scenario Key | Yes | Revenue Result, Deal Financial Result | Actual vs plan |
| Financial Line | One financial line item (Opex Recovery, Opex, EBITDA, ...) with unit and sign convention | Financial Line Key | Yes | Deal Financial Result | Deal financial table rows |
| Pipeline Stage | One pipeline stage with its qualification status and open/won flags | Pipeline Stage Key | No | Pipeline Snapshot | Qualified / Unqualified, Predesign, Won |
| Deal | One new deal, with deal value and value label (for example "POC") | Deal Key | Yes | Deal Status, Deal Financial Result, Commentary | Deal selection and headers |
| Deal Status Line | One workstream, or the Overall line | Status Line Key | No | Deal Status | Rows of the deal matrix |
| RAG Status | One deal RAG state with display label, legend label, sort, and colour token | RAG Status Key | No | Deal Status | Status display (pending Q-16) |
| Function | One VOIS function for penetration analysis | Function Key | Pending Q-29 | Penetration Result | Penetration matrix rows |
| Sourcing Channel | VOIS, Third Party, Local Market / Onshore | Sourcing Channel Key | No | Penetration Result | Share of spend split |

### 3.1 Date

- Daily grain. Range: first day of the earliest fiscal year in history (Q-45; synthetic default FY22) to the last day of the current fiscal year.
- Fiscal year: **proposed** April to March, labelled by end year (FY27 = 1 Apr 2026 to 31 Mar 2027). Inferred from the deck showing "FY27 YTD" alongside Jul-26 to Sep-26 data. Must be confirmed (Q-23).
- Required attributes: Date, Month Start, Month Label (`MMM-YY`, for example `Jul-26`) with Month Sort, Fiscal Year (`FY27`) with sort, Fiscal Year Long Label (`FY 2026` style, as shown on slide 15, pending Q-23), Fiscal Quarter (`Q1` to `Q4`), Fiscal Month Number, Calendar Year.
- Reporting-period attributes merged from the Reporting Period Control source: `Is Published Month`, `Is Current Reporting Month`, `Months From Reporting Month` (0 = current reporting month, negative = earlier, positive = future). These support Future-period cells (slide 3), Last 6 / 12 Months windows, and the default reporting month (Q-14).
- Facts relate on the first day of the month (`Month Start`) for monthly facts.
- Marked as the model Date table.

### 3.2 KPI

Required attributes (governed metadata, supplied by the business; synthetic in the first cut and flagged as such):

| Attribute | Allowed values / meaning | Notes |
|---|---|---|
| KPI Code, KPI Name | Business key and display name | Names from the deck are used as labels only |
| Pillar | Customer Centricity, Growth Mindset, Operating Model Simplicity, Be Unrivalled, Partnership Success | Single value per KPI assumed (Q-24) |
| KPI Category | Core KPIs, People & Engagement, Productivity & Operational Excellence, Risk & Compliance, Talent & Capability | P05 groups and dictionary tabs. The P05 matrix header says "Pillar" but shows categories (Q-24) |
| Metric Type | Leading, Operational, Category | P04 "Type of Metrics" |
| Programme | CSM, VOE, or blank | P06 |
| Domain | CSM, CAM, Sales, Solution Management, Pricing, CLM, VOE, Revenue Assurance, Cost & Delivery, Financial Transparency, Data Enablement, or blank | P06 |
| Strategic Theme | For example Create Measurable Impact, Enable Business Growth | P06 overview cards |
| Unit Type | Currency €m, Currency €, Percent, Count, Score, Decimal, Days, FTE | Drives dynamic format string |
| Decimal Places | Integer | Consistent precision (design-taste §6) |
| Directionality | Higher is better, Lower is better, Within band, Not applicable | **Business-supplied.** Never inferred from deck colours (Q-24) |
| Aggregation Rule | Sum, Ratio of components, Latest period, Average of periods, Reported only | **Business-supplied** (Q-24) |
| Status Tolerance, Status Tolerance Type | Number; Relative % or Absolute | Parameter for the proposed status rule (Q-25) |
| Authoritative Source | Name of the source of record | Q-34 for KPIs that also have domain facts |
| Definition, Logic | Text | KPI dictionary (P05), tooltips, Help |
| Business Owner | Text or blank | Not invented |
| Metadata Status | Approved, Synthetic, Pending | Visible marker requirement AC-D07 |

### 3.3 KPI Scorecard Layout

- Grain: one row represents one KPI placed on one scorecard view.
- Columns: Scorecard Layout Key, Scorecard (Business Performance, Detailed View, Time View, Centre Level Analysis, Horizon 2, Service Tower Levers, VOIS Goals, Service Tower Delivery), KPI Key, Group Sort, Row Sort, Display Label (optional override).
- Uniqueness: (Scorecard, KPI Key) is unique.
- Purpose: the deck shows different KPI subsets and orders per page (for example P08 shows six KPIs per pillar; P03 shows four to nine). This is governed configuration, not report-hard-coded filters.
- Constraint for implementation: Power BI sort-by-column requires a one-to-one mapping between a display column and its sort column, so per-scorecard order cannot be a sort-by-column on KPI Name. The `data-modeler` and `visual-designer` must achieve the deck row order without duplicating KPI semantics (for example by sorting on a hidden order measure or a scorecard-specific row label). The approach is an implementation choice; the order itself is an acceptance criterion.

### 3.4 Organisation (pending Q-17, Q-20)

Proposed structure, to be confirmed:

- **Centre**: Centre (country-named delivery centre: Albania, Egypt, Hungary, India, Romania, Turkey, South Africa, UK, Germany, Brazil in the deck), Country, Area (parent). Plus one aggregate member `All Centres` (display "VOIS Overall") flagged `Is Aggregate Member`.
- **Service Line**: Service Line (Technology VOIS, Business VOIS, AI & Data Service, Corporate Functions, CARE, Enabling Functions, Other in the deck), Service (parent, the RLS "Service" scope), Service Tower Label (for example TVOIS, BVOIS, CFST, if towers are aliases of service lines). Plus aggregate member `All Service Lines`.
- **Customer**: Customer, Customer Group, Is Paying Entity. Plus aggregate member `All Customers`. Synthetic data uses generic labels (Customer A to E) unless the user authorises real OpCo names (Q-22).

If the business confirms that Service Tower is a different concept from Service Line, or that Area is not the parent of Centre, this section changes and G1 re-opens for the organisation dimensions.

---

## 4. Relationship design

All relationships are one-to-many from dimension to fact, single direction, active, unless listed under exceptions.

| From (1) | Column | To (*) | Column | Cardinality | Direction | Active | Rationale |
|---|---|---|---|---|---|---|---|
| Date | Date | KPI Result | Month Start | 1:* | Single | Yes | Monthly scorecard time |
| Date | Date | NPS Survey Result | Survey Month Start | 1:* | Single | Yes | Survey timing for FY and timeline |
| Date | Date | Revenue Result | Month Start | 1:* | Single | Yes | Revenue time |
| Date | Date | Pipeline Snapshot | Snapshot Month Start | 1:* | Single | Yes | Snapshot time |
| Date | Date | Deal Status | Month Start | 1:* | Single | Yes | RAG history |
| Date | Date | Deal Financial Result | Month Start | 1:* | Single | Yes | MTD / YTD |
| Date | Date | Penetration Result | Period Start | 1:* | Single | Yes | Penetration period (Q-41) |
| Date | Date | Commentary | Month Start | 1:* | Single | Yes | Commentary period |
| KPI | KPI Key | KPI Result | KPI Key | 1:* | Single | Yes | KPI attributes |
| KPI | KPI Key | KPI Scorecard Layout | KPI Key | 1:* | **Both** | Yes | Exception E-01 |
| Centre | Centre Key | KPI Result | Centre Key | 1:* | Single | Yes | Centre scope; Area RLS path |
| Service Line | Service Line Key | KPI Result | Service Line Key | 1:* | Single | Yes | Service line scope; Service RLS path |
| Service Line | Service Line Key | NPS Survey Result | Service Line Key | 1:* | Single | Yes | Conformed |
| Service Line | Service Line Key | Revenue Result | Service Line Key | 1:* | Single | Yes | Conformed |
| Service Line | Service Line Key | Pipeline Snapshot | Service Line Key | 1:* | Single | Yes | Conformed |
| Customer | Customer Key | KPI Result | Customer Key | 1:* | Single | Yes | Customer scope (P11) |
| Customer | Customer Key | NPS Survey Result | Customer Key | 1:* | Single | Yes | Conformed |
| Customer | Customer Key | Revenue Result | Customer Key | 1:* | Single | Yes | Conformed |
| Customer | Customer Key | Pipeline Snapshot | Customer Key | 1:* | Single | Yes | Conformed (OpCo) |
| Customer | Customer Key | Penetration Result | Paying Entity Key | 1:* | Single | Yes | Paying entity, if conformed (Q-30) |
| Survey | Survey Key | NPS Survey Result | Survey Key | 1:* | Single | Yes | Survey basis |
| Revenue Classification | Revenue Classification Key | Revenue Result | Revenue Classification Key | 1:* | Single | Yes | Revenue model / FTE basis |
| Scenario | Scenario Key | Revenue Result | Scenario Key | 1:* | Single | Yes | Actual vs Target |
| Scenario | Scenario Key | Deal Financial Result | Scenario Key | 1:* | Single | Yes | Actual vs Business Plan |
| Financial Line | Financial Line Key | Deal Financial Result | Financial Line Key | 1:* | Single | Yes | Deal financial rows |
| Pipeline Stage | Pipeline Stage Key | Pipeline Snapshot | Pipeline Stage Key | 1:* | Single | Yes | Qualification and stage |
| Deal | Deal Key | Deal Status | Deal Key | 1:* | Single | Yes | Deal |
| Deal | Deal Key | Deal Financial Result | Deal Key | 1:* | Single | Yes | Deal |
| Deal | Deal Key | Commentary | Deal Key | 1:* | Single | Yes | Deal Commentary; non-deal rows use a `Not applicable` member |
| Deal Status Line | Status Line Key | Deal Status | Status Line Key | 1:* | Single | Yes | Matrix rows |
| RAG Status | RAG Status Key | Deal Status | RAG Status Key | 1:* | Single | Yes | Status display |
| Function | Function Key | Penetration Result | Function Key | 1:* | Single | Yes | Penetration rows |
| Sourcing Channel | Sourcing Channel Key | Penetration Result | Sourcing Channel Key | 1:* | Single | Yes | Share split |

Tables with **no relationships** (by design):

| Table | Reason |
|---|---|
| Security Access | Read by RLS filter expressions on Centre and Service Line, and by the user display-name measure. No relationship avoids bidirectional security propagation (security-design §5) |
| Refresh Metadata | Single-row table read by the Last Refreshed measure |
| Field parameter and selector tables (§6) | Disconnected by design |

Commentary is intentionally **not** related to Centre, Service Line, or Customer (ADR-012, Q-42).

### 4.1 Filter-path review

- No fact-to-fact relationships.
- No many-to-many relationships.
- Only one bidirectional relationship (E-01), on a leaf configuration table that reaches only KPI Result. It is not on any RLS path.
- Deal is shared by Deal Status, Deal Financial Result, and Commentary through single-direction relationships, so there is no ambiguous path.
- Date reaches every fact directly; no fact reaches another fact.

### 4.2 Architecture exceptions

| ID | Exception | Justification | Risk | Approval |
|---|---|---|---|---|
| E-01 | Bidirectional relationship KPI ↔ KPI Scorecard Layout | Layout membership must filter KPI Result so that each scorecard shows exactly its configured KPI set. The alternative (wrapping every measure in TREATAS) spreads layout logic through all DAX | Low: the layout table is a small leaf; within one scorecard the KPI-to-layout mapping is one-to-one | Part of G1 |
| E-02 | Explicit aggregate members (All Centres, All Service Lines, All Customers) in conformed dimensions, with reported overall values in KPI Result | Non-additive scorecard KPIs need reported overall values (ADR-003) | Medium: visuals must exclude aggregate members from axes; measures must not sum across members; RLS interaction (Q-43) | Part of G1 |
| E-03 | Deal Status stores the Overall line as a status line alongside workstreams | Homogeneous grain of "one RAG assessment"; matches the deck matrix | Low | Part of G1 |

No snowflaking: Area is an attribute of Centre, Service is an attribute of Service Line.

---

## 5. Data contract (schema level)

The data contract defines the files or source objects the model expects. For the first cut these are synthetic CSV files (subject to Q-22). When real sources are named, each subject is mapped to its real source and this contract is reconciled (G1 re-opens for source strategy).

Conventions:

- Location: `data/synthetic/` for the first cut, read through a single Power Query parameter `DataRootPath`. No personal paths, no credentials.
- File names: `synthetic_<subject>.csv` (the `synthetic_` prefix is mandatory while data is synthetic).
- Encoding UTF-8, comma delimiter, header row, ISO dates (`YYYY-MM-DD`), decimal point `.`, no thousands separators.
- Keys are integers unless stated. Business codes are text.
- Blank means unknown; it is never a substitute for zero.

### 5.1 Fact sources

**`kpi_result`** (KPI Result)

| Column | Type | Required | Notes |
|---|---|---|---|
| kpi_code | text | Yes | FK to KPI |
| month_start | date | Yes | First day of month |
| centre_code | text | Yes | Centre code or `ALL` |
| service_line_code | text | Yes | Service line code or `ALL` |
| customer_code | text | Yes | Customer code or `ALL` |
| actual_value | decimal | No | Blank when status is Pending or Not Applicable |
| target_value | decimal | No | Blank when no target applies |
| numerator_value | decimal | No | Only for `Ratio of components` KPIs |
| denominator_value | decimal | No | Only for `Ratio of components` KPIs |
| data_status | text | Yes | `Reported`, `Pending`, `Not Applicable` (Q-28) |

Uniqueness: (kpi_code, month_start, centre_code, service_line_code, customer_code).

**`nps_survey_result`**

| Column | Type | Required | Notes |
|---|---|---|---|
| survey_code | text | Yes | FK to Survey |
| survey_month_start | date | Yes | Month the wave closed (Q-07) |
| customer_code | text | Yes | |
| service_line_code | text | Yes | |
| promoters | integer | Yes | |
| passives | integer | Yes | Displayed as "Neutrals" in the deck (Q-33) |
| detractors | integer | Yes | |
| invited | integer | No | Denominator for response rate (Q-35) |
| csat_score_sum | decimal | No | For weighted CSAT average (Q-36) |
| csat_response_count | integer | No | |

Uniqueness: (survey_code, customer_code, service_line_code). Respondent-level data is **not** in the contract (personal data risk and not needed for the design).

**`revenue_result`**: month_start, service_line_code, customer_code, revenue_model, fte_basis (`FTE`, `Non-FTE`), scenario (`Actual`, `Target`), amount_eur (decimal, euros, not millions). Unique on all non-amount columns.

**`pipeline_snapshot`**: snapshot_month_start, opportunity_id (text), opportunity_name (text), customer_code, service_line_code, pipeline_stage, opportunity_value_eur (decimal), is_major_deal (boolean, Q-39), won_date (date, blank unless won). Unique on (snapshot_month_start, opportunity_id).

**`deal_status`**: deal_code, status_line (`Overall` or workstream name), month_start, rag_status. Unique on (deal_code, status_line, month_start).

**`deal_financial_result`**: deal_code, financial_line, month_start, scenario (`Actual`, `Business Plan`), amount_eur. Unique on (deal_code, financial_line, month_start, scenario).

**`penetration_result`**: period_start (date), function_code, paying_entity_code, sourcing_channel, spend_eur (decimal), fte_count (decimal). Unique on (period_start, function_code, paying_entity_code, sourcing_channel). Period granularity pending Q-41.

**`commentary`**: commentary_id, month_start, page_context, context_member (text, for example a pillar, domain, tower, or service line name), deal_code (blank if not a deal comment), comment_type, title, body, status (optional), sort_order. Unique on commentary_id.

### 5.2 Dimension sources

`kpi` (attributes in §3.2), `kpi_scorecard_layout` (§3.3), `centre`, `service_line`, `customer`, `survey` (survey_code, survey_name, survey_start, survey_end), `revenue_model` (name, sort), `pipeline_stage` (stage, qualification_status, is_open, is_won, sort), `deal` (deal_code, deal_name, deal_value_eur, deal_value_label, sort), `deal_status_line` (name, is_overall, sort), `rag_status` (code, display_label, legend_label, sort, colour_token), `financial_line` (name, unit_type, sign_convention, sort), `function` (code, name, sort), `sourcing_channel` (name, sort), `reporting_period_control` (month_start, is_published).

### 5.3 Security and metadata sources

- `security_access` (synthetic only in Git): user_principal_name, display_name, first_name, area_scope (Area name or `ALL`), service_scope (Service name or `ALL`). Grain and semantics in `security-design.md`.
- Refresh Metadata is generated by Power Query at refresh time; it has no source file.

### 5.4 Data-quality rules the data-modeler must enforce or report

| Rule | Behaviour |
|---|---|
| Uniqueness keys in §5.1 | Stop and report duplicates with evidence; do not deduplicate silently |
| Orphan codes (fact code not in dimension) | Report; map to an explicit `Unknown` member only if the user approves that rule |
| `actual_value` present with `data_status` Pending or Not Applicable | Report as a contract violation |
| Negative counts | Report |
| Months after the current reporting month in KPI Result | Allowed only for targets; report actuals |

---

## 6. Helper and parameter tables

| Table | Kind | Used on | Purpose |
|---|---|---|---|
| Time Window | Disconnected selector (Last 6 Months, Last 12 Months, All History) | P04 | Pill slicer limits matrix month columns using `Months From Reporting Month` |
| Period Selector | Disconnected selector (FY YTD, Q1, Q2, Q3, Q4) | P02 | Period tabs; labels follow the current fiscal year (for example FY27 YTD) |
| Key Metric parameters | Field parameters, one per page where the metric list is a set of measures | P09, P12, P13 (and P10 if in scope) | "Key Metric" dropdowns |
| KPI selection | Slicer on KPI (filtered by layout) | P07 Trend "Select KPI", P11 "Key Metric" | KPI Result pages select a KPI row, not a measure |
| Revenue Unit | Field parameter (€M / %) | P13 | Unit toggle |
| Matrix Row Dimension | Field parameter (By Service Line / By Customer) | P13 | Matrix row switch |
| NPS Period Basis | Field parameter (FY / Survey) on timeline axis | P09 | Reporting basis (Q-07) |

Field parameters versus calculation groups: field parameters are chosen because each switch changes which measure or column is shown on one page. A calculation group would apply to every measure in the model and is not needed for the designed behaviour. The `dax-engineer` may propose a calculation group if dynamic formatting across mixed-unit KPI rows proves cleaner; that proposal returns through `bi-orchestrator` because it changes model objects.

---

## 7. Data-modeler handoff summary

Approved inputs after G1: this file, `solution-architecture.md`, `security-design.md`, `architecture-decisions.md`.

- Implement the tables, grains, keys, and relationships in §2 to §4 exactly.
- Implement aggregate members as explicit dimension rows with `Is Aggregate Member`.
- Merge Reporting Period Control into Date; generate Date in Power Query or as a governed source (data-modeler choice), April fiscal start only after Q-23 is confirmed.
- Load from `DataRootPath`; no credentials or personal paths.
- Explicit data types for every column; currency columns in euros (display in €m is formatting, owned by DAX/format strings).
- Hide technical keys and component columns; descriptions on every table.
- Security Access table and RLS roles per `security-design.md`, synthetic personas only.
- Synthetic data generation (if authorised): a reproducible script under `scripts/` with a fixed seed that writes `data/synthetic/synthetic_*.csv` conforming to §5, covering every designed state (Pending, Not Applicable, Future, missing target, zero denominator, each RAG state, each status outcome).
