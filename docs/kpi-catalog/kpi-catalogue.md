# VOIS Hub 2.0: KPI Catalogue (Contract Skeleton)

| Item | Value |
|---|---|
| Status | Proposed for G1. No contract here is approved until the user approves G1. |
| Author role | `bi-architect` |
| Skill used | `kpi-semantic-design` |
| Model | `docs/architecture/semantic-model.md` |
| Questions | `docs/requirements/open-questions.md` |

## How to read this catalogue

Each contract has a **Basis** that says where its meaning comes from:

| Basis | Meaning | DAX may proceed after G1? |
|---|---|---|
| Design-evidenced | The formula is stated by labels on the approved design (for example "% of YTD Target, YTD Actual, YTD Target") | Yes |
| Standard (confirm) | A widely used industry definition proposed by the architect. The user must confirm or replace it at G1 | Yes, only if confirmed at G1 |
| Metadata-driven | The logic is generic; per-KPI behaviour comes from governed KPI attributes (directionality, aggregation, tolerance). In the first cut those attributes are synthetic and flagged | Yes, generic logic only, if the rule shape is approved at G1 |
| Unresolved | Meaning is not available. The DAX engineer must not implement beyond a clearly labelled placeholder | No |

Values shown in the deck are placeholder data. They are never used as targets, thresholds, or expected results. Where deck values contradict a standard formula, the contradiction is recorded.

Formatting: one decimal for €m values (design-taste §6 examples: €2,487M, 97.2%), negatives in brackets where the deck shows brackets (P14), percentage-point variances suffixed `pp`. Final number formats are owned by `dax-engineer` and `visual-designer` within design-taste.

---

## 1. Shared vocabularies

### 1.1 KPI Status (P04, P06, P07, P08 and snapshot counts)

| State | Proposed rule (metadata-driven, Q-25) |
|---|---|
| On Track | Actual meets or beats Target in the KPI's direction |
| Caution | Actual misses Target, but by no more than the KPI's Status Tolerance |
| Attention Needed | Actual misses Target by more than the Status Tolerance |
| (no status) | No target, or data status is Pending or Not Applicable, or the month is in the future |

"Meets or beats in the KPI's direction": Higher is better → Actual ≥ Target. Lower is better → Actual ≤ Target. Within band → rule unresolved (Q-25). Not applicable → no status.

Tolerance: Relative % → miss ≤ Tolerance × |Target|; Absolute → miss ≤ Tolerance. Values per KPI are business-supplied (Q-24).

**Status: Standard (confirm) for the rule shape; Metadata-driven for values.** If the user supplies a different rule (for example fixed bands per pillar), the rule is replaced before DAX.

### 1.2 Target band (P09, P11, P12, P13 matrices)

Legend states in the deck: Target Met, Near Target, Below Target, No Data, N/A, Pending.

Proposal: Target Met = On Track, Near Target = Caution, Below Target = Attention Needed, using the same rule as 1.1. No Data = no row for that cell. N/A and Pending = data status. **Q-25 asks whether the two vocabularies are the same rule with different labels.**

### 1.3 Data states (P04 legend, design-taste §6)

| State | Proposed meaning (Q-28) |
|---|---|
| Actual value | `data_status = Reported` and month ≤ current reporting month |
| Not Applicable (N/A) | `data_status = Not Applicable` supplied by source |
| Pending (data not yet provided) | `data_status = Pending` supplied by source, month ≤ reporting month |
| Future period (not yet due) | Month after the current reporting month (derived from Date) |
| No Data | No row exists for the cell |

### 1.4 Trend class (P04)

Improving / Stable / Declining. **Unresolved** (Q-26): the comparison basis (last month vs prior month, or a window), the "minimal change" threshold, and how directionality applies (a falling Average Resolution Time shown as "Declining" in the deck contradicts a lower-is-better reading). The deck values are placeholders and cannot define the rule.

### 1.5 Deal RAG (P14)

Legend: On Track, At Risk but Under Control, Missed Target / At Risk, Not Available / To Be Initiated, Completed / On Track. Cells display short labels ("At Risk" in both amber and red). Proposal: the source supplies one of the five states per status line per month; the display label and colour token come from the RAG Status dimension. **Q-16 confirms the five states, their short labels, and colours.** No RAG is computed from financials unless the user supplies a rule.

---

## 2. Generic scorecard KPI contracts (KPI Result)

These apply to every KPI row in `KPI Result` (P02 to P08, P10, P11). They are written once and parameterised by KPI attributes, so the DAX engineer does not invent per-KPI logic.

### KPI: Actual (scorecard)

- Business Question: What did this KPI achieve for the selected month and scope?
- Business Definition: The reported actual value of the KPI for the selected period and organisational scope.
- Logical Formula: For a single month: the `Actual Value` of the row matching the selected KPI, month, and scope. Scope selection: when no specific Centre is in filter context, use the All Centres member; likewise for Service Line and Customer. When a specific member is in filter context, use that member's row. Never sum across scope members.
- Multi-month periods (YTD, quarter): by `Aggregation Rule`: Sum → sum of monthly actuals; Ratio of components → sum(numerator) / sum(denominator); Latest period → actual of the latest month in the period with `Reported` status; Average of periods → mean of monthly actuals with `Reported` status; Reported only → blank for multi-month periods.
- Aggregation: Custom, metadata-driven.
- Time Behavior: Month, Fiscal YTD to the selected month, fiscal quarter (P02).
- Target / Thresholds: n/a (see Target, Status).
- Dimensions: Date, KPI, Centre, Service Line, Customer, KPI Scorecard Layout.
- Edge Cases: Pending / Not Applicable → blank with the data-state label available separately; multiple KPIs in context → blank (no cross-KPI totals); multiple specific scope members selected (for example two centres) → **Unresolved** (Q-31): blank or recomputed per Aggregation Rule.
- Authoritative Source: KPI Result source (Q-21, Q-34).
- Business Owner: Unresolved.
- Dependencies: KPI attributes Aggregation Rule, Unit Type.
- Status: Metadata-driven. READY for generic logic after G1; per-KPI values BLOCKED until business supplies metadata (Q-24).

### KPI: Target (scorecard)

- Logical Formula: Same scope and period selection as Actual, applied to `Target Value`. YTD target follows the same Aggregation Rule (Sum → sum of monthly targets).
- Edge Cases: No target → blank and status "no status". Whether a centre or service line without its own target inherits the overall target is **Unresolved** (Q-32); default: no inheritance.
- Status: Metadata-driven; Q-32 open.

### KPI: Variance and Variance %

- Logical Formula: Variance = Actual − Target. For Percent unit KPIs, Variance is shown in percentage points (pp). Variance % = (Actual − Target) / |Target| for non-percent units.
- Display: signed, with direction arrow; colour follows status, not the sign (for lower-is-better KPIs a negative variance is good).
- Edge Cases: Target blank or zero → Variance % blank.
- Basis: Design-evidenced (labels "Var", "Variance", "vs Target", "pp").

### KPI: Month-on-Month Change

- Logical Formula: Actual(selected month) − Actual(previous month); percentage-point change for Percent units; % change for others where the deck shows % (P07 "MoM %").
- Edge Cases: previous month not Reported → blank.
- Basis: Design-evidenced. Whether the deck's "MoM" on P03 is absolute or % per KPI is a formatting choice by Unit Type.

### KPI: KPI Status

- Per §1.1. Returned as a label and a colour token, never as a colour alone (design-taste §3).

### KPI: Total KPIs, On Track, Caution, Attention Needed (snapshot counts, P04, P06)

- Logical Formula: Count of distinct KPIs in the current layout selection (scorecard, pillar or domain) for the current reporting month, split by status.
- **Unresolved** (Q-27): whether KPIs with Pending, Not Applicable, or no target count in Total KPIs. The deck placeholder (12 total = 5 + 4 + 4 = 13) cannot settle it.
- Status: BLOCKED on Q-27 for the Total; the three status counts are READY once §1.1 is approved.

### KPI: Reporting Month (display)

- Definition: the current reporting month = latest month with `Is Published Month` = true in Reporting Period Control (Q-14).
- Status: Standard (confirm) via Q-14.

---

## 3. Customer NPS family (NPS Survey Result, P09)

| KPI | Logical formula | Basis | Status |
|---|---|---|---|
| Promoters (#) | Sum of promoters | Design-evidenced | READY |
| Neutrals (#) | Sum of passives (deck label "Neutrals"; StartYourProject "Passives") | Design-evidenced | READY; label choice Q-33 |
| Detractors (#) | Sum of detractors | Design-evidenced | READY |
| NPS Respondents | Promoters + Passives + Detractors | Standard (confirm) | Confirm Q-33 |
| Customer NPS | (Promoters − Detractors) / Respondents × 100, shown as an integer score | Standard (confirm) | Q-33. The deck shows 81 with 2,957 / 596 / 289 counts, which computes to 69. Placeholder inconsistency recorded |
| NPS Response Rate (%) | Respondents / Invited | Standard (confirm) | Q-35 (denominator) |
| Customer Satisfaction | Sum(CSAT score) / CSAT response count | Standard (confirm) | Q-36 (scale, aggregation) |
| Promoter / Neutral / Detractor share | Each count / Respondents | Design-evidenced (100% stacked) | READY |
| Prior comparison (FY 2025 vs FY 2026) | Same KPI for the prior fiscal year (FY basis) or prior survey (Survey basis) | Unresolved | Q-07 |

- Time Behavior: FY basis aggregates all survey waves whose survey month falls in the fiscal year; Survey basis shows one wave. Q-07 confirms.
- Dimensions: Date (FY), Survey, Service Line, Customer.
- Target: NPS target from KPI Result for KPI "Customer NPS" at the matrix cell's scope (Q-32). Target band per §1.2.
- Edge Cases: Respondents = 0 → NPS blank (not zero); Invited blank → Response Rate blank.
- Authority: Q-34. Scorecard pages show "Customer NPS" from KPI Result; this page computes it from survey counts. Values must reconcile where scopes overlap, or one source must be named authoritative.

---

## 4. Revenue and efficiency family

### 4.1 Revenue Metrics (P11, from KPI Result)

KPIs on the page: Cost Efficiency Delivered (€m), BAU Revenue (€m), Committed Growth (FTEs), Overheads (€m), Overheads (%), Total Cost (€m). They use the generic contracts in §2 with Customer scope.

| KPI | Logical formula | Basis | Status |
|---|---|---|---|
| Card YTD, Target, Var | Generic Actual / Target / Variance for fiscal YTD | Design-evidenced | READY after Q-23, Q-24 |
| Card MTD, Target, Month | Generic for the selected month | Design-evidenced | READY |
| Plan Alignment: % of YTD Target | YTD Actual / YTD Target for the selected Key Metric | Design-evidenced | READY; direction for cost KPIs Q-37 |
| Plan Alignment: Variance, Variance % | YTD Actual − YTD Target; / YTD Target | Design-evidenced | READY |
| Overheads (%) | **Unresolved**: Overheads / which base? | Unresolved | Q-37 |
| Business meaning of BAU Revenue, Cost Efficiency Delivered, Committed Growth | **Unresolved** | Unresolved | Q-37, Q-38 |

### 4.2 FTE & Non-FTE Based Revenue (P13, from Revenue Result)

| KPI | Logical formula | Basis | Status |
|---|---|---|---|
| Total Revenue YTD | Sum of Actual amount across all revenue models, fiscal YTD | Standard (confirm) | Q-38: is Total Revenue the sum of the six models? Is it the same as BAU Revenue on P11? |
| <Model> Revenue YTD (Consumption Based, Passthrough Net, Fixed-Fee, Other Recovery, Performance Based, Opex Recovery) | Sum of Actual for that model, fiscal YTD | Design-evidenced | READY; model definitions Q-38 |
| FTE / Non-FTE split | Sum by FTE basis | Design-evidenced | READY; classification rule Q-38 |
| % share (unit toggle %) | Amount / Total Revenue (same filter context) | Unresolved | Q-38: share of total revenue, or share within the model? |
| Not applicable ("—") | A model with no FTE split shows "—" | Design-evidenced | Which models have no split: Q-38 |
| Actual vs Target timeline | Monthly Actual and Target | Design-evidenced | READY |

---

## 5. Sales pipeline family (P12, from Pipeline Snapshot)

All measures evaluate the **latest snapshot in the selected period** (semi-additive). Never sum across snapshots.

| KPI | Proposed logical formula | Basis | Status |
|---|---|---|---|
| Pipeline Value (€m) | Sum of opportunity value for open stages | Standard (confirm) | Q-39 (which stages are open; which value, TCR or annual) |
| Opportunity Count (#) / Opportunity Volume | Count of open opportunities | Standard (confirm) | Q-39 |
| Qualified / Unqualified Opportunities (value and count) | As above, split by qualification status | Design-evidenced | READY after Q-39 stage mapping |
| Qualification mix | Qualified value / Pipeline Value | Design-evidenced | READY after Q-39 |
| Pipeline Growth (%) | **Unresolved**: vs previous snapshot, or vs start of FY? | Unresolved | Q-39 |
| Won YTD | **Unresolved**: value or count of opportunities won in fiscal YTD | Unresolved | Q-39 |
| Revenue in Predesign | Sum of value in the Predesign stage | Standard (confirm) | Q-39 |
| Revenue from Top Deals / Major Deal Contribution | **Unresolved**: definition of a top / major deal | Unresolved | Q-39 |
| New TCR | **Unresolved** | Unresolved | Q-39 |
| Top 10 Opportunities | Top 10 open opportunities by Pipeline Value | Design-evidenced | READY |

---

## 6. New deal family (P14)

| KPI | Proposed logical formula | Basis | Status |
|---|---|---|---|
| Deal Value | Deal attribute; show Deal Value Label (for example "POC") when no value | Design-evidenced | Q-40 (static or monthly) |
| Overall Status, workstream status | RAG of the status line for the selected deal and month | Design-evidenced | Q-16 (states), Q-40 (Overall reported or derived) |
| RAG journey | RAG per status line per month over the six months up to the selected month | Design-evidenced | READY; window length confirm Q-40 |
| Opex Recovery, Opex, EBITDA (€m): MTD Actual, MTD Business Plan, MTD Variance | Sum for the selected month by scenario; Variance = Actual − Business Plan | Design-evidenced | READY after Q-37 (scenario naming) |
| Same: YTD | Fiscal YTD to the selected month | Design-evidenced | READY after Q-23 |
| EBITDA (%) | **Unresolved** denominator (the deck's placeholder values do not match EBITDA / Opex Recovery) | Unresolved | Q-40 |
| EBITDA % variance | In percentage points | Design-evidenced | After EBITDA % resolved |
| Variance colour | Favourable in green, adverse in red; favourability per financial line sign convention | Metadata-driven | Q-40 (Opex: lower is favourable?) |

---

## 7. Penetration family (P15)

| KPI | Proposed logical formula | Basis | Status |
|---|---|---|---|
| VOIS Share (% of Spend) | VOIS channel spend / total spend, same function and paying entity | Standard (confirm) | Q-41 |
| Third-Party Share (% of Spend) | Third-party spend / total spend | Standard (confirm) | Q-41 |
| Local Market / Onshore Share (% of Spend) | Local market spend / total spend | Standard (confirm) | Q-41 |
| VOIS Share (% of FTE) | VOIS FTEs / total FTEs | Standard (confirm) | Q-41 |
| Number of VOIS FTEs | Sum of VOIS channel FTEs | Design-evidenced | READY |
| Function "% of VOIS cost" | Function VOIS spend / total VOIS spend across functions | Standard (confirm) | Q-41 |
| VOIS Penetration, Share of Wallet (StartYourProject names) | **Unresolved**: are these the same as VOIS Share (% of Spend)? | Unresolved | Q-41 |

---

## 8. Other StartYourProject KPI names

| Name | Mapping |
|---|---|
| Total KPIs, On Track, Caution, Attention Needed, Reporting Month | §2 |
| Customer NPS, Promoters, Passives, Detractors | §3 |
| BAU Revenue, Total Revenue, FTE Revenue, Non-FTE Revenue, Plan Alignment, Cost Efficiency, Committed Growth | §4 |
| Pipeline Value, Qualified Opportunities, Unqualified Opportunities, New TCR, Opportunity Volume, Major Deal Contribution | §5 |
| Workstream RAG Status, Deal Financial Overview | §6 |
| VOIS Penetration, Share of Wallet | §7 |
| Actual, Target, Variance, Month-on-Month Trend | §2 |

## 9. Scorecard KPI register

The deck names roughly 110 scorecard KPI rows across P02 to P08 and P10 (inventory §6.2). Several appear under slightly different names on different pages (for example "Customer Satisfaction (CSAT)", "Customer CSAT", "Customer Satisfaction"; "Client Escalations (No. of Cases)", "Customer Escalations"; "SLA at Target (% KPIs)", "SLAs at Target"). Whether these are the same KPI is a business decision (Q-24).

The register is delivered as the `kpi` and `kpi_scorecard_layout` sources in the data contract. For the first cut it is populated from deck labels, with every metadata column flagged `Metadata Status = Synthetic`. The business must supply, per KPI: canonical name, Pillar, Category, Metric Type, Programme/Domain/Theme, Unit Type, Directionality, Aggregation Rule, Status Tolerance, Definition, Logic, Owner, Authoritative Source. Until supplied, the report shows the synthetic marker (AC-D07) and KPI status cannot be released (G7).
