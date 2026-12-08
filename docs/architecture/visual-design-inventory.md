# VOIS Hub 2.0: Visual Design Inventory (`dashboard-design.pptx`)

| Item | Value |
|---|---|
| Status | Draft design input to G1. Not an approved design specification. |
| Author role | `visual-designer`, Early Design Collaboration mode |
| Gate served | G1 (requirements and architecture) |
| Source deck | `design-materials/dashboard-design.pptx` (27 slides, 13.333 × 7.5 in) |
| Policy | `design-materials/design-taste.md` (mandatory where explicit) |
| Intake | `StartYourProject.txt` |
| Data | `data/` contains only `.gitkeep`. No source data was available to check feasibility against. |

This document lists what the target design shows: pages, states, slicers, and the data each visual displays. It does not define KPI meaning, directionality, targets, thresholds, or model structure. Those belong to `bi-architect`. Where the deck hints at semantics (for example a value coloured green while below target), the hint is recorded as a question, not as a rule.

---

## 1. Inspection evidence and method

| Check | Result |
|---|---|
| `design-taste.md` read in full | Passed |
| `StartYourProject.txt` read in full | Passed |
| Deck rendered to PDF (LibreOffice 24.2 headless), then rasterised with `pdftoppm` at 177 dpi (2360 px wide, which matches canvas width) | Passed. All 27 slide images were opened and viewed. |
| Shape tree read with `python-pptx` (positions, text, images, groups) | Passed for all 27 slides |
| Hyperlinks or click actions in the deck | None. No slide has `hlinkClick` or slide-jump actions, so the interactions below are inferred from the visuals. |
| Speaker notes | Slide 3 only, containing just the slide number. |
| Colour, font, and size usage tallied from slide XML | Passed (native shapes only, not text inside embedded screenshots) |
| `design-materials/backgrounds/page-background.png` and `landing-background.png` | Opened and viewed |
| Font fidelity | Approximate. Segoe UI is not installed in this environment, so LibreOffice substituted DejaVu Sans and Calibri was replaced by Carlito. Native-shape text in the renders is wider than the original and wraps in places (for example "1 2" for "12"). Overlapping text in the renders is a rendering artefact, not a design defect. Text values were taken from the shape tree, not the raster. |
| Embedded screenshot content | Many slides embed PNG screenshots for tables and charts. They were read visually from the renders. Their pixel positions are estimates (±10 px). |
| Power BI Desktop | Not available in this environment. Every "native feasible" statement below needs Desktop validation. |

### Coordinate convention

The canvas area in every slide sits at y = 0.675 in to 6.85 in (13.333 × 6.17 in). Its ratio is 2.16:1, which matches the 2360 × 1090 canvas. Conversions:

- `canvas_x_px = x_in × 177`
- `canvas_y_px = (y_in − 0.675) × 177`

Values given as "px" are canvas px on the 2360 × 1090 page.

---

## 2. Slide classification

"Native" means the slide is built from editable PowerPoint shapes, usually with embedded screenshot tables. "Flattened" means the whole slide is a single mockup image, usually higher fidelity.

| Slide | Build | Page (proposed) | Role | Notes |
|---:|---|---|---|---|
| 1 | Native over `landing-background.png` | Welcome / Access | Page | The glass card is part of the background image. Text, avatar, access summary, and the Start Here button sit on top of it. |
| 2 | Flattened | Business Performance – Key Metrics | Page (target) | Includes the header user/access area. |
| 3 | Native + screenshots | 360° Scorecard – Time View | Page | Pillar tabs, Performance Snapshot strip, time-window toggle, historical heatmap matrix, legend strip. |
| 4 | Native + screenshot | Centre Level Analysis | Page, default state (Matrix) | Shows the "KPI Dictionary" control. |
| 5 | Native + screenshot | Centre Level Analysis | State (KPI Dictionary) | Category tabs with counts, plus a "Matrix View" control to return. |
| 6 | Native + screenshots | Horizon 2 KPIs | State: CSM overview | Domain tabs (CSM-family) and a CSM/VOE toggle. Footer reads "C2 General". |
| 7 | Native | Horizon 2 KPIs | State: VOE overview | VOE domain tabs. The five theme cards are empty, so VOE KPI content is not designed. |
| 8 | Native + screenshots | Horizon 2 KPIs | State: domain detail (CAM) | Performance Snapshot plus Detailed KPI Performance table. |
| 9 | Flattened | 360° Scorecard – Detailed View | Page | All plus five pillar tabs, Area and Service Line dropdowns, Business Commentary. |
| 10 | Native + screenshots | Service Tower Performance Levers | State: Detailed View (default) | |
| 11 | Native + screenshots | Service Tower Performance Levers | State: Trend View | Includes a "Select KPI" dropdown. |
| 12 | Native + screenshots | Service Tower Performance Levers | State: Commentary View | |
| 13 | Native + screenshots | VOIS Goals | Page | |
| 14 | Native | (none) | Exact duplicate of 13 | Pixel diff against slide 13 is empty. Excluded. |
| 15 | Flattened | Customer NPS | Page (target, higher fidelity) | Has a six-state matrix legend. |
| 16 | Native + screenshots | Customer NPS | State: no performance matrix (wide timeline) | Breadcrumb reads "VOIS Goals", which is a placeholder error. |
| 17 | Native + screenshots | Customer NPS | State: with performance matrix | Three-state legend. Same breadcrumb error. |
| 18 | Flattened, plus a magenta freeform overlay | Service Tower Delivery (Customer Centricity) | Page, not in the 13-page list | A magenta shape covers part of the subtitle. It looks like a redaction or annotation. See Q-02. |
| 19 | Native + screenshots | Revenue Metrics | Page | |
| 20 | Native + screenshots | Sales Pipeline Metrics | Page | |
| 21 | Native + screenshots | FTE & Non-FTE Based Revenue | Page, default state | €M/% toggle |
| 22 | Flattened | FTE & Non-FTE Based Revenue | State: matrix with By Service Line / By Customer toggle | Higher fidelity than 21. |
| 23 | Native + screenshots | New Deal View | State: Summary (default) | |
| 24 | Native + screenshots | New Deal View | State: Financial Overview | Adds a Deal slicer. |
| 25 | Native + screenshots | VOIS Penetration | Page | Show Filters switch, off. |
| 26 | Flattened | Global navigation | State: 360° VOIS Scorecard dropdown menu open over Business Performance | Rest of the page dimmed. |
| 27 | Flattened | Business Performance – Key Metrics | Variant of slide 2 without the user/access area | Not a separate template. |

Totals: 27 slides. 15 distinct page layouts are designed, counting Service Tower Delivery. There are 13 interaction-state or variant slides, one duplicate (14), and no blank slides.

---

## 3. Page inventory

### 3.1 Global application shell (all analytical pages)

| Element | What the deck shows | design-taste rule (governs) | Deviation note |
|---|---|---|---|
| Header bar | White bar at y 0–64 px (deck native shapes). The logo uses "VOIS" in red and "Hub" in black/navy. | 0,0,2360,96 | The deck header is about 64 px tall. design-taste specifies 96 px, so follow design-taste. |
| Home icon | x ≈ 267 px | (none) | Page navigation to Welcome |
| Primary nav items | 360° VOIS Scorecard · Customer Centricity · Growth Mindset · Operating Model Simplicity · Be Unrivalled · Partnership Success · VOIS Story · Help & Support. The selected item is red with an underline bar. A chevron (^) on slide 26 marks a dropdown. | Nav area 245,14,1710,58. Selected item red with a 3 px underline. | (none) |
| User/access area | Display name, "Access : Area - All \| Service - All", person icon | 1980,12,350,64 | Needs the user display name and RLS scope. See D-04. |
| Breadcrumb | "Home > Section > Page" at y ≈ 80 px | Below the page title in design-taste | The deck places the breadcrumb above the title. design-taste §9 says "Breadcrumb sits below the page title". Treat this as a conflict (Q-09). |
| Page icon tile + title | Pink rounded tile with a bar-chart icon at x ≈ 19 px, y ≈ 120 px, 67 × 64 px. Title reads "Section \| Subject" with the subject in red. | Page title 32 (units: see Q-08) | (none) |
| Subtitle | Grey/blue one-liner | 14, #536EAE | (none) |
| Filter band | Labelled dropdowns at x ≈ 1055–1770 px and y ≈ 102–184 px, then a vertical divider and "Last Refreshed" | Heading band 20,104,2320,118 | (none) |
| View toggles | Pill pairs or triples at the top right (x ≈ 1689–2339 px, y ≈ 187–280 px) | Pill tabs: 34 px high, selected #D70265 | The deck uses a red-to-purple gradient (#E90233 → #A801A3) on selected pills and a pale blue (#ECF2FA) on unselected pills. design-taste specifies a solid #D70265 for selected and white or #FFF7FB for unselected. Follow design-taste. |
| Footer strip | Pink gradient strip at y ≈ 1040–1080 px, "Powered by DAIS" at the right. Slide 6 shows "C2 General" at the bottom left. | 20,1055,2320,18 | Use the strip as part of the background or as a shape. See Q-10 on classification text. |
| Background | `page-background.png` on all native report slides | White with pale-pink wave | The image includes a light top-bar shadow. Check alignment against the 96 px header. |

### 3.2 Pages

The architect should confirm which of these become separate Power BI pages and which become bookmark states. The recommendations here are visual-design advice only.

| # | Page (deck title) | Nav section | Slides | Purpose (from deck subtitle) | Layout summary | Recommendation |
|---:|---|---|---|---|---|---|
| P01 | Welcome / Access | (none, landing page) | 1 | Greeting, access summary, Start Here | Full-bleed landing art. Card text at x ≈ 577–1700 px, y ≈ 260–680 px. Start Here button at 1400,643,294,80 (design-taste: about 260 × 56). | Page |
| P02 | Business Performance \| Key Metrics | 360° VOIS Scorecard | 2, 27, 26 | "Performance snapshot across financial, customer and people metrics" | 2 × 4 grid with 7 KPI cards and sparklines (≈ 460 × 220 px each). Talent & Culture table with FY27 YTD and Q1–Q4 tabs. Right column: Focus Area Commentary (≈ 440 px wide). | Page. design-taste template 2 ("Executive key metrics"). It is missing from the StartYourProject page list (Q-01). |
| P03 | 360° VOIS Scorecard \| Detailed View | 360° VOIS Scorecard | 9 | "Detailed KPI performance across strategic pillars" | Tabs: All plus 5 pillars. Five pillar KPI tables in two columns. Business Commentary panel on the right. | Separate page (the menu on slide 26 lists it as its own entry) |
| P04 | 360° VOIS Scorecard \| Time View | 360° VOIS Scorecard | 3 | "Track the progress of strategic Horizon 2 initiatives across all the pillars" (placeholder text reused) | Pillar tabs. Performance Snapshot strip (27,291,1637,99). Time-window toggle panel (1680,293,664,97). Historical heatmap matrix (27,408,2317,584). Legend strip (27,1008,2317,60). | Separate page |
| P05 | 360° VOIS Scorecard \| Centre Level Analysis | 360° VOIS Scorecard | 4, 5 | "Benchmarking KPI performance across VOIS centers and service lines" | Full-width matrix (18,210,2328,804) with a "How to use this page" strip. The dictionary state uses category tabs and a KPI/Definition/Logic table. | Page with 2 bookmark states |
| P06 | 360° VOIS Scorecard \| Horizon 2 KPIs | 360° VOIS Scorecard ("CSM" in the menu) | 6, 7, 8 | "Track the progress of strategic Horizon 2 initiatives across all the pillars" | Domain tabs, CSM/VOE toggle (2090/2220,235, 119 × 34). Overview: 2 columns of theme cards plus a Strategic Summary panel (≈ 1790–2340 px). Detail: Snapshot plus a KPI table. | Page with bookmark states |
| P07 | 360° VOIS Scorecard \| Service Tower Performance Levers | 360° VOIS Scorecard | 10, 11, 12 | "Analyze service tower performance drivers, trends and strategic actions across key business metrics" | Left Key Metrics Summary (34,296,604,750). Right area (658,296,1676,750) switches between Comparison matrix, Trend chart, and three commentary columns (≈ 568 px each). | Page with 3 bookmark states |
| P08 | 360° VOIS Scorecard \| VOIS Goals | 360° VOIS Scorecard (breadcrumb) | 13 (14 is a duplicate) | "Comprehensive view of performance across key pillars …" | Three equal pillar cards (19/796/1574, 231, 747 × 481) and Strategic Comments (19,737,2301,290) | Page. It is not in the slide 26 menu (Q-03). |
| P09 | Customer Centricity \| NET PROMOTER SCORE | Customer Centricity | 15, 16, 17 | "Track customer sentiment, advocacy and satisfaction across service lines and customers" | KPI strip (35,243,2305,136) with seven current-vs-prior pairs. Main panel (39,401,1706,623) with three charts and a matrix. Strategic Summary (1766,401,573,623). | Page. FY/Survey shown as a toggle. "YEARLY" badge next to the title. |
| P10 | Service Tower Delivery | Customer Centricity | 18 | "Monitor service delivery compliance, KPI performance and op… lines" (partly covered) | Overall Performance banner and Service Line Performance chips. Three-chart row: bar vs target, historical trend, SLA heatmap. Five-column commentary. | Not in the 13-page list (Q-02). design-taste has no template for it. |
| P11 | Growth Mindset \| Revenue Metrics | Growth Mindset | 19 | "Monitor revenue, cost efficiency, growth commitments and financial performance across service lines" | Two ribbon groups (REVENUE & GROWTH, COST & EFFICIENCY) with three KPI cards each. Three charts, a matrix, and Strategic Summary. | Page |
| P12 | Growth Mindset \| Sales Pipeline Metrics | Growth Mindset | 20 | "Monitor pipeline value, qualification, opportunity volume and major deal contribution …" | Three ribbon groups (PIPELINE SCALE, PIPELINE MOMENTUM, DEAL VALUE). Three charts. Matrix and Top 10 table. Strategic Summary. | Page |
| P13 | Growth Mindset \| FTE & Non-FTE Based Revenue | Growth Mindset | 21, 22 | Subtitle copied from Revenue (placeholder) | REVENUE MODEL PERFORMANCE ribbon with seven KPI groups. Three charts, a matrix, and Strategic Summary. | Page |
| P14 | Growth Mindset \| New Deal View | Growth Mindset | 23, 24 | Subtitle copied from Revenue (placeholder) | Summary: deal × workstream RAG matrix (35,231,1710,788) and Deal Commentary (1766,231,573,793). Financial: Selected Deal (35,231,1710,181), Workstream Status (34,426,1710,181), Financial table plus RAG journey (32,617,1710,407). | Page with 2 bookmark states |
| P15 | Growth Mindset \| VOIS Penetration | Growth Mindset | 25 | "Sharing [Share] of wallet analysis across functions and paying entities" | Penetration matrix (35,231,1710,788) with a Show Filters switch. Strategic Commentary (1766,231,573,793). | Page with an optional filter-panel state |
| P16 | Help & Support | Help & Support | (none) | (none) | Not designed in the deck | Required by StartYourProject, but there is no design input (Q-04) |
| (none) | Exceptions Report | 360° VOIS Scorecard menu (slide 26) | (none) | (none) | Not designed | Q-03 |
| (none) | VOIS Story | Top nav | (none) | (none) | Not designed | Q-03 |
| (none) | Operating Model Simplicity / Be Unrivalled / Partnership Success sections | Top nav | (none) | (none) | No pages designed under these sections | Q-03 |

The 360° VOIS Scorecard dropdown on slide 26 lists: Business Performance, Detailed View, Time View, Center Level Analysis, CSM, Exceptions Report, Service Tower Performance Levers. The flyout shows a description panel on the left ("Track our overall performance across financial, customer, people and operational metrics …") and the menu items on the right, each with an icon and a chevron. The highlighted item uses a pink fill with red text.

---

## 4. Bookmark and interaction inventory

### 4.1 Every interactive state shown in the deck

| ID | Page | Control (deck) | States | Slides | Position (px) | Recommended mechanism | Bookmarks |
|---|---|---|---|---|---|---|---:|
| I-01 | All pages | Top nav items | One per section, 8 items | all | y ≈ 14–72 | Native buttons with Page navigation action, one selected style per page | 0 |
| I-02 | All pages | Nav dropdown flyout (360° Scorecard; Customer Centricity and Growth Mindset implied by breadcrumbs) | Closed / open (dimmed overlay plus menu) | 26 | Flyout ≈ 263,75,783,385 | Option A: per-page bookmark pair (open/close) per dropdown. Option B (recommended): drop the hover flyout. Section click opens the section's first page, and a sub-page pill row (Page navigator or buttons) appears in the heading band. | A: 2 × menus × pages (≈ 30–90). B: 0 |
| I-03 | All pages | Home icon / breadcrumb segments | (none) | all | Home ≈ 267,40 | Buttons with Page navigation | 0 |
| I-04 | P01 | Start Here | (none) | 1 | 1400,643,294,80 | Button with Page navigation (target page: Q-05) | 0 |
| I-05 | P02 | FY27 YTD / Q1 / Q2 / Q3 / Q4 | 5, single-select | 2, 27 | ≈ 1303,705,562,50 | Native button (tile) slicer on a period attribute | 0 |
| I-06 | P04 | Pillar tabs (Customer Centricity … Partnership Success) | 5, single-select | 3 | 27–1648, 222, 301 × 46 each | Native button slicer on Pillar | 0 |
| I-07 | P04 | Last 6 Months / Last 12 Months / All History | 3, single-select | 3 | 1703/1899/2115, 318, ≈ 177–198 × 46 | Button slicer on a disconnected window table, or bookmarks applying a date filter. The slicer approach needs DAX/model support (D-07). | 0 (slicer) or 3 |
| I-08 | P03 | All / 5 pillars tabs | 6 | 9 | ≈ 28–1500, 335, ≈ 160–300 × 46 | Button slicer on Pillar. Behaviour when a single pillar is selected is not designed (Q-06). | 0, or 6 if the layout changes |
| I-09 | P05 | KPI Dictionary ↔ Matrix View | 2 | 4, 5 | 1212,130,218,39 + icon | Bookmarks (visibility swap) | 2 |
| I-10 | P05 | Dictionary category tabs: Core KPIs (7), People & Engagement (15), Productivity & Operational Excellence (12), Risk & Compliance (8), Talent & Capability (10) | 5 | 5 | 27–1591, 222, 181–460 × 46 | Button slicer on KPI Category. Counts in the labels need a measure or label column. | 0 |
| I-11 | P05 | Matrix expand/collapse category rows (chevrons) | Per row group | 4 | In-matrix | Native matrix expand/collapse | 0 |
| I-12 | P06 | CSM / VOE toggle | 2 | 6, 7, 8 | 2090/2220,235,119 × 34 | Bookmarks, because domain tab sets and overview layouts differ | 2 |
| I-13 | P06 | Domain tabs. CSM set: CSM, CAM, Sales, Solution Management, Pricing, CLM. VOE set: VOE, Revenue Assurance, Cost & Delivery, Financial Transparency, Data Enablement. | 6 + 5 | 6, 7, 8 | 27–1307, 222, 181–281 × 46 | The first tab in each set shows the overview layout; the others show the domain-detail layout. Minimum: 2 detail-state bookmarks plus a Domain button slicer. Simpler: one bookmark per tab. | 2–11 |
| I-14 | P07 | Detailed View / Trend View / Commentary View | 3 | 10, 11, 12 | 1689/1889/2089,233,181–241 × 46 | Bookmarks (design-taste §9 names this case) | 3 |
| I-15 | P07 | Select KPI (inside Trend card) | Single-select | 11 | ≈ 2017,335,283 × 45 | Field parameter or KPI slicer (D-06) | 0 |
| I-16 | P09 | FY / Survey | 2 | 15, 16, 17 | 2089/2218,197–201,119 × 34 | Bookmarks if layout or visual sets differ. A slicer on reporting basis if only the period grain changes (Q-07). | 0–2 |
| I-17 | P09 | Performance matrix present / absent | 2 layouts | 16 vs 17 | Matrix ≈ 95,720,1615,290 | Unclear trigger (Q-07). design-taste says "where the selected mode requires it". | 0–2 |
| I-18 | P09 | "YEARLY" badge next to title | Indicator | 15–17 | 1027,119,120,42 | Dynamic text label; may reflect FY/Survey | 0 |
| I-19 | P13 | €M / % | 2 | 21, 22 | 2089/2218,187,119 × 34 | Field parameter or calculation group with a button slicer (DAX dependency) | 0 (or 2) |
| I-20 | P13 | Matrix By Service Line / By Customer | 2 | 22 | ≈ 1373,730,350,35 | Field parameter on matrix rows | 0 (or 2) |
| I-21 | P14 | SUMMARY / FINANCIAL OVERVIEW | 2 | 23, 24 | 1820/2062,187,230/274 × 34 | Bookmarks. The Deal slicer appears only in Financial (hide/show). | 2 |
| I-22 | P15 | Show Filters switch | 2 | 25 | ≈ 1650,255,60,32 | Bookmarks (show/hide panel). Panel content is not designed (Q-11). | 2 |
| I-23 | All analytical pages | Reset (design-taste §11) | 1 per page | not in deck | (none) | One "default state" bookmark per page with slicers | ≈ 13 |
| I-24 | P05 | KPI info "i" icon | Tooltip / nav | 4 | 1430,130 | Tooltip or bookmark trigger | 0 |
| I-25 | Many | Tooltips | Not shown in the deck | (none) | (none) | Report-page tooltips (design-taste §11) | 0 |
| I-26 | Many | Drill-through | Not shown in the deck | (none) | (none) | design-taste §11 asks for KPI, customer, service line, centre, and deal drill-through, but the deck has no target drill pages (Q-12) | 0 |

### 4.2 Bookmark count estimate

| Scope | Count |
|---|---:|
| View-state bookmarks (I-09, I-12, I-13 minimum, I-14, I-21, I-22) | 13 |
| Optional states (I-07 ×3, I-13 extra ×9, I-16 ×2, I-17 ×2, I-19 ×2, I-20 ×2) | +0 to +20 |
| Reset/default bookmarks (I-23) | ≈ 13 |
| Nav flyouts if kept as bookmarks (I-02, option A) | +30 to +90 |
| Total, recommended path (slicers and field parameters where layouts don't change, no flyout bookmarks) | about 26–30 |
| Total, maximal path (everything as bookmarks, flyouts on every page) | about 130+ |

Power BI bookmarks belong to one page. A navigation flyout that is copied onto every page therefore needs its own bookmark pair on each page, and each copy has to be maintained separately. This is why option B is recommended for I-02.

---

## 5. Slicer inventory

Positions are canvas px. Dropdown boxes in the native slides are 218 × 42 px with a label of about 39 px above. design-taste §9 specifies a standard 250 × 58 or compact 180 × 52 slicer with a 12 px gap. In the deck the gap is about 23 px, so follow design-taste.

| ID | Label (deck) | Type / style | Pages (slides) | Position (label top-left → box) | Default shown | Implied field | Suggested sync |
|---|---|---|---|---|---|---|---|
| S-01 | Key Metric : | Dropdown, single-select | P09 (15–17), P11 (19), P12 (20), P13 (21–22), P10 (18) | Label 1055,102 → box 1067,142,218,42 (native). Slide 15: ≈ 1147,145,215,40. Slide 18: ≈ 1303,160,300,40. | Customer NPS / Bau Revenue / Unqualified Opportunities / Total Revenue / SLAs at Target | Field parameter or KPI selector, scoped per page (different metric lists) | Do not sync (metric lists differ by page) |
| S-02 | Service Line : | Dropdown | P03 (9), P09, P10, P11, P12, P13 | Label 1296,102 → box 1308,142,218,42. Slide 9: ≈ 1367,147,262,42. Slide 18: ≈ 1648,160,308,40. | All | Service Line (values seen: Technology VOIS, Business VOIS, AI & Data Service, Corporate Functions, CARE, Enabling Functions, Other) | Sync across Customer Centricity and Growth Mindset pages (pending decision) |
| S-03 | Customers : | Dropdown. The box has no chevron on slides 16–21, so it may be a search box (Q-13). | P09, P11, P12, P13 | Label 1538,102 → box 1552,142,218,42 | All | Customer (values seen: Customer A–E placeholders; Germany, UK, Vodafone Group/Ireland, Vodafone Business, Vodacom, Partner Markets, Accenture, IOT) | Sync with S-02 pages |
| S-04 | Area | Dropdown | P03 (9) | ≈ 1083,147,262,42 | All | Area (also the RLS scope) | Sync with any Area use |
| S-05 | Month : | Dropdown, single-select | P14 (23, 24) | Slide 23: label 1193,82 → box 1207,123,218,42. Slide 24: label 1220,102 → box 1232,142,218,42. | Mar-26 | Reporting Month | P14 only (or a global reporting month, Q-14) |
| S-06 | Deal : | Dropdown | P14 Financial state only (24) | Label 979,102 → box 991,142,218,42 | All (the overview shows a single deal, "WoWi") | Deal | P14 only. Single-select with a default is needed (Q-15). |
| S-07 | Select KPI | Dropdown inside the visual card | P07 Trend (11) | ≈ 2017,335,283,45 | Billable Revenue | KPI / field parameter | Local |
| S-08 | Pillar tabs | Button/tile slicer (pills, 301 × 46) | P04 (3), P03 (9, with All) | y 222 (P04); y ≈ 335 (P03) | Customer Centricity (P04); All (P03) | Pillar | Optional sync P03↔P04 |
| S-09 | FY27 YTD / Q1–Q4 | Segmented tile slicer | P02 (2, 27) | ≈ 1303,705,562,50 | FY27 YTD | Period (FY YTD / fiscal quarter) | Local |
| S-10 | Last 6 / Last 12 Months / All History | Pill tile slicer in a container panel | P04 (3) | Panel 1680,293,664,97. Pills at 1703/1899/2115,318. | Last 6 Months | Relative time window (disconnected) | Local |
| S-11 | KPI Category tabs with counts | Pill tile slicer | P05 dictionary (5) | 27–1591,222,h 46 | Core KPIs (7) | KPI Category | Local (could sync with matrix grouping) |
| S-12 | Domain tabs and CSM/VOE | Pill tile slicer plus a two-state toggle | P06 (6–8) | Tabs y 222. Toggle 2090/2220,235. | CSM / CSM | Programme (CSM/VOE) → Domain | Local |
| S-13 | FY / Survey | Two-state toggle | P09 (15–17) | 2089/2218,197,119 × 34 | FY | Reporting basis | Local |
| S-14 | €M / % | Two-state toggle | P13 (21–22) | 2089/2218,187,119 × 34 | €M | Unit (field parameter / calc group) | Local |
| S-15 | By Service Line / By Customer | Two-state toggle | P13 (22) | ≈ 1373,730,350,35 | By Service Line | Matrix row dimension | Local |
| S-16 | Show Filters | Switch | P15 (25) | ≈ 1650,255,60,32 | Off | Hidden secondary filter panel (content undefined) | Local |
| (none) | Last Refreshed | Non-interactive metadata | P03–P15 | 1483–1797,111–116, label plus date and time | "15 Sep 2026 \| 10:30 AM" (slide 18 shows "Sep-26") | Refresh timestamp | n/a |

StartYourProject asks for slicers that the deck does not show: Reporting Month as a global slicer, Date/Period, Domain outside P06, KPI/Key Metric outside the pages above, Centre, Year/FY outside P09, and Survey. Centre appears only as matrix columns on P05. Reporting Month appears only as a displayed value ("Jul-26") on P04 and P06, and as a slicer on P14. See Q-14.

Alignment observations (deck, before design-taste correction):
- The three dropdowns share their top edge (y 142) and height (42), and are spaced 241–244 px apart. Their right edge (1770) is followed by a vertical divider at about 1797.
- Toggle pairs share x positions 2089 and 2218 (119 × 34) on P06, P09, and P13, so their right edges line up across pages. Keep this.
- Pill tab rows start at x 27 and y 220–222 on P04, P05, P06, and P07, which gives a consistent tab baseline.
- Slide 23 places the Month slicer 20 px higher (y 123) than slide 24 (y 142). This is a deck inconsistency; use one baseline.

---

## 6. Design-implied data needs

These are labels the design displays, recorded so the architect can scope the model. They are not KPI definitions. Values in the deck are placeholder data and must not be copied; several contradict each other across slides (for example Billable Revenue is €2,487M on slide 2 and €601m on slide 10).

### 6.1 Cross-cutting needs

| Need | Where | Note |
|---|---|---|
| Actual, Target, Variance (absolute and %/pp), MoM change, Month per KPI | Almost every page | The KPI-as-rows tables (P03, P05, P06, P07, P08, P11 matrix) mix units (€m, %, count, score) in one column. This implies a generic KPI fact or a dynamic-format measure pattern (D-01). |
| KPI status: On Track / Caution / Attention Needed (P04, P06) | P04, P06, P07, P08, P09 | Plus counts per status (Total KPIs, On Track, Caution, Attention Needed) |
| Matrix target band: Target Met / Near Target / Below Target / No Data / N/A / Pending | P09 (15), P11, P12, P13 | Six-state legend on slide 15; three-state on 17, 19, 20 |
| Trend class: Improving / Stable / Declining | P04 | Icon plus label pill |
| Cell states: Not Applicable (N/A), Pending (data not yet provided), Future period (not yet due) | P04 | Three distinct non-value states, which design-taste §6 requires |
| Deal RAG: On Track / At Risk but Under Control / Missed Target-At Risk / Not Available-To Be Initiated / Completed-On Track | P14 | Five-state legend. In the deck "At Risk" appears in both amber and red fills (Q-16). |
| KPI directionality | All status colouring | The deck shows lower-is-better cases: Escalation Rate 2.8% vs 3.0% is green; Customer Escalations 12 vs 10 is red; Overheads Var −€2.0m is green; Opex variance (€2.4m) is green; Third-party Spend Reduction −4% vs −5% is green; "≤ 5" and "≤ 20" targets on P06. The architect must define directionality per KPI. |
| Commentary text with title, body, status, and type (Highlight / Area of Focus / Priority Action; Performance / Key Driver / Action) | P02, P03, P06, P07, P08, P09–P15 | Requires a commentary source, scoped by page, pillar, domain, service tower, deal, and period (D-02) |
| KPI dictionary attributes: KPI name, Definition, Logic, Category | P05 | KPI dimension attributes |
| Last refreshed date and time | P03–P15 | Refresh metadata (D-03) |
| User display name, Area access, Service access | Header (all), P01 | USERPRINCIPALNAME() returns the UPN, not a display name. A user mapping is needed and is RLS-sensitive (D-04). |
| Period attributes: Month (MMM-YY), FY (FY22–FY26, FY27 YTD), fiscal quarter, MTD, YTD | All | The fiscal-year convention (FY27 YTD shown alongside Jul-26 to Sep-26 data) must be defined by the architect. |

### 6.2 Per page

| Page | Displayed KPI / measure labels | Dimensions / breakdowns | Formats seen | Targets / comparisons |
|---|---|---|---|---|
| P02 | Billable Revenue, SPI Cost Savings, VF OFCF, VF EBITDA, Spirit Beat Engagement, Customer NPS, Pipeline. Talent table: Promoted / Progressed – G to F Female; % F band MIN moved or exited; % TT promoted or progressed; % G and TT promoted or progressed. Commentary: Talent, EBITDA, Pipeline. | Period (FY27 YTD, Q1–Q4), Month (sparkline), quarter (YTD Trend mini-bars) | € compact (€2,487M, €3.1B), %, signed score (+42), ±% / ±ppts vs Target | Target; variance vs target with ▲▼; MoM trend sparkline; YTD trend columns |
| P03 | Customer Centricity: NPS, Customer Escalations, Customer CSAT, Repeat Business %. Growth Mindset: Billable Revenue, SPI Cost Savings, Pipeline, Win Rate. Operating Model Simplicity: Process Automation %, FTE Productivity, Unit Cost Reduction, Digital Adoption. Be Unrivalled: VOIS Brand Index, Employee Engagement, Diversity & Inclusion, Talent Retention, Learning & Development, Internal Mobility, Leadership Bench Strength, Inclusion Index, Health & Wellbeing. Partnership Success ("Partenrship" typo in deck): Strategic Deals, Partner Satisfaction, Joint Solutions, Co-sell Revenue. | Pillar, Month, Area, Service Line | €M/B, %, decimal (1.24), count | Target, MoM (pts, %, absolute) |
| P04 | Customer Centricity example: CSAT, NPS, Customer Retention Rate, Client Escalations (No. of Cases), Service Request Closure Rate, First Contact Resolution (FCR), Average Resolution Time (Days), Voice of Customer Actions Closed, Strategic Account Coverage, Partnership Deal Conversion Rate. Snapshot: Total KPIs, On Track, Caution, Attention, Reporting Month. | Pillar; Type of Metrics (Leading / Operational / Category); KPI; Month columns (Sep-26 … Jan-26, newest first) | count, %, decimal days | Trend class; heatmap vs target; N/A, Pending, Future |
| P05 | Core KPIs: Total Cost per FTE (€), Payroll, Committed Growth (FTEs), Cost Efficiency Delivered (€m), Opex (€m), Enabling Functions Overheads, Total FTEs. People & Engagement: Employee Engagement, Voluntary Attrition %, Training Completion %. Productivity & Operational Excellence: SLA at Target (% KPIs), No. of Problem Jobs, Services with KPIs (%). Risk & Compliance: Financial Control Compliance %, Risk Incidents (No.). Talent & Capability: Critical Skill Coverage %, Leadership Pipeline (No.). Tab counts suggest 7 / 15 / 12 / 8 / 10 = 52 KPIs. | Pillar / KPI Category > KPI; Month; Target; VOIS Overall; Countries/Centres: Albania, Egypt, Hungary, India, Romania, Turkey, South Africa, UK, Germany, Brazil | €, %, count, €m decimal | Target; centre cells coloured green/red vs target (directional) |
| P06 | CSM overview themes: Create Measurable Impact (Revenue from New Services (€m), Cost Optimization (€m), Productivity Improvement (%)); Enable Business Growth (New Logos (#), Pipeline Value (€m), Win Rate (%)); Unite as One VOIS (Employee Engagement (%), Collaboration Index, Internal Mobility (%)); Increase Customer Intimacy (Strategic Account Growth (%), Account Penetration (%), Customer NPS, Contract Renewal Rate (%), Customer Satisfaction); Drive Operational Excellence (SLA at Target (%), Process Automation (%), Cost to Serve (€)). CAM detail: CAM capability maturity score; CAM process adoption rate; Client escalations post-quarterly charge packs; Customers / Buyers logged in CRM; Stagnant opportunities in pipeline (>90 days); VOIS revenue originating from partnership deals. VOE themes (no KPIs designed): Revenue Leakage; Financial Management; Cost Transparency & Control; Data Driven View Of The Business; Outcome Led Delivery. Snapshot: Domain, Total KPIs, On Track, Caution, Attention Needed, Reporting Month. Strategic Summary: Programme Update text plus Status. | Programme (CSM/VOE), Domain, Strategic Theme, KPI, Month | %, €m, count, score, "≤ n" targets | Target, status dot plus label |
| P07 | Billable Revenue, VF EBITDA, Cost Efficiency, OFCF, Service Delivery KPIs, Talent KPIs, Customer NPS, Spirit Beat | Service Tower. Detailed view: CFST, CARE, TVOIS, BVOIS. Trend view: Business VOIS, CARE, TVOIS, Corporate Functions (inconsistent, Q-17). Month (Sep-25 to Aug-26). | €m, %, score | Value, MoM %, status dot (no label); Actual/Target/Variance per tower; trend by tower |
| P08 | Customer Centricity: Customer NPS, Client Retention Rate, Escalation Rate, Customer Satisfaction (CSAT), On-time Delivery, Net Promoter Score (Strategic). Growth Mindset: Billable Revenue, Revenue Growth (YoY), New Clients, Strategic Deals Pipeline, Cross-sell Ratio, Horizon 2 Revenue. Operating Model Simplicity: Cost Efficiency, OFCF, Process Automation Rate, Standardisation Adoption, Resource Utilisation, Third-party Spend Reduction. Strategic Comments (empty). | Pillar, KPI, Month (Aug-26) | €m, %, decimal, count | Target; actual cell green/amber/red fill |
| P09 | Customer NPS, Customer Satisfaction, NPS Response Rate (%), NPS Respondents, Promoters (#), Neutrals (#), Detractors (#). Distributions: Promoters / Neutrals / Detractors share. | FY (FY2026 vs FY2025; FY22–FY26 timeline), Survey (alternative basis), Service Line (Corporate Functions, Technology VOIS, Business VOIS, Other, CARE), Customer (A–E) | integer, decimal (4.4), %, count | Prior-year comparison; matrix vs "applicable target" (six states) |
| P10 | SLAs at Target: Current, Target, Variance (pp), Reporting Month; per Service Line value; monthly SLA % by Service Tower; commentary Performance / Key Driver / Action per tower | Service Line / Tower: AI & Data Service, Business VOIS, CARE, Corporate Functions, Technology VOIS. Month (Apr-26 to Sep-26; Nov-25 to Sep-26). | %, pp | Target 95.0% shown as a reference line; overall vs selected service line |
| P11 | Revenue & Growth: Cost Efficiency Delivered (€m), BAU Revenue (€m), Committed Growth (FTEs). Cost & Efficiency: Overheads (€m), Overheads (%), Total Cost (€m). Each card shows YTD, Target, Var, plus MTD, Target, Month. Plan Alignment: % of YTD Target, YTD Actual, YTD Target, Variance, Variance %. | Service Line (+ Overall VOIS), Customer, Month (Dec-25 to Oct-26) | €m one decimal, FTEs, %, pp | YTD and MTD target, variance; plan scale 0–120% |
| P12 | Total / Qualified / Unqualified Opportunities (value plus count), Pipeline Growth (%), Won YTD, Revenue in Predesign, Revenue from Top Deals, Pipeline Value (€m), Opportunity Count (#), qualified/unqualified share, Top 10 Opportunities (Opportunity Name, Pipeline Value) | Service Line, Customer/OpCo (Germany, UK, Vodafone Group / Ireland, Vodafone Business, Vodacom, Partner Markets, Accenture, IOT), Opportunity, Qualification status | €m one decimal, count, % | No explicit targets shown on this page |
| P13 | Total Revenue YTD, Consumption Based YTD, Passthrough Net YTD, Fixed-Fee YTD, Other Recovery YTD, Performance Based YTD, Opex Recovery YTD, each split into FTE and Non-FTE (€ and % share); Actual vs Target timeline | Revenue type / model, FTE vs Non-FTE, Service Line, Customer, Month | €m, %, "—" for not applicable | Target only in the timeline |
| P14 | Deal Value (or "POC"), Overall RAG and workstream RAG (Engagement / Governance; Contract & Commercial Management; Transition & KT; Solution Realisation; Transformation; Enablement). Financial: Opex Recovery (€m), Opex (€m), EBITDA (€m), EBITDA (%) with MTD and YTD Actual, Business Plan, Variance. RAG history by month. Deal Commentary. | Deal (WoWi, SNAP, IE COPS, DE COPS), Workstream, Month (Oct-25 to Mar-26) | €m, negatives in brackets, pp | Business Plan; RAG status |
| P15 | VOIS Share (% of Spend), Third-Party Share (% of Spend), Local Market / Onshore Share (% of Spend), VOIS Share (% of FTE), Number of VOIS FTEs; function "% of VOIS cost" | Function (CARE, Finance Ops, Technology VOIS), Paying entity / OpCo (DE, UK, IE, Group, Vodacom, Other OpCos, All) | %, integer | (none) |
| P01 | User first name, Area access, Service access | User | text | (none) |

---

## 7. Visual feasibility notes

### 7.1 Technology choice per visual pattern

| Pattern | Pages | Proposed technology | Why / limits |
|---|---|---|---|
| KPI card: title, period tag, icon tile, value, "▲ x vs Target", target, sparkline | P02 | Native: new Card visual (value plus reference labels) with an overlaid native area/line chart for the sparkline. Candidate: HTML Content Lite or Deneb for a single-visual card. | Sparkline-in-card and icon tile need composition of several native visuals. Validate in Desktop. |
| Table with MoM sparkline and YTD mini-columns | P02 | Native table with sparklines (line and column) | Supported natively. Exact colouring of the last column needs validation. |
| Heatmap KPI matrix with trend pill, N/A grey, Pending clock icon, hatched future period | P04 | Native matrix with conditional background, icon rules, and text | Hatched pattern and pill chips are not native. Nearest: pale grey fill plus a "—" or "Not due" label. Merged, coloured "Type of Metrics" group cells are approximated with the row hierarchy in tabular layout. |
| Matrix with leading columns (Month, Target, VOIS Overall) then a centre column group, collapsible categories | P05 | Native matrix | Fixed leading measure columns before a dynamic column group need a model or DAX pattern, such as a column-header table or calculation group (D-05). Horizontal scroll inside the matrix is acceptable; the page itself does not scroll. |
| KPI dictionary | P05 | Native table with word wrap | Needs KPI Definition and Logic attributes |
| Small themed KPI tables with status dots | P03, P06, P08 | Native tables with conditional icons | The deck uses dots without labels in places, which violates design-taste §3/§10. Add label or icon shape. |
| Snapshot status counts with icon tiles | P04, P06 | Native new Card visual (multi-callout) plus images/shapes | (none) |
| Service tower grouped Actual/Target/Variance matrix | P07 | Native matrix (columns: tower, then values) | Mixed-format rows need dynamic format strings or a calculation group (DAX) |
| Multi-series trend lines | P07, P09, P10, P11, P13 | Native line chart | ≤ 4 series. Line widths per design-taste. |
| Commentary columns (title plus body cards with coloured left rule, status chip) | P07 (Commentary), P10, right panels | Native: table or multi-row card, or new Card visual bound to a commentary table. Candidate: HTML Content Lite (styled narrative blocks). | Native gets close to the target in readability, but not in card styling. HTML Content Lite needs governance approval (G-01). |
| 100% stacked columns (Promoters / Neutrals / Detractors) | P09 | Native | The deck uses status green/amber/red for categories, which design-taste §3 restricts (Q-18) |
| Prior-vs-current KPI strip | P09 | Native new Card visual with reference label | (none) |
| Bar vs single target line | P10 | Native bar chart with constant line | If targets vary per service line, use error bars or a Deneb candidate |
| Plan Alignment bullet/progress (0–120% scale, marker at 100%) | P11 | Candidate Deneb (bullet), justified as a bullet chart (design-taste §7 prefers bullet; gauges are banned). Native fallback: single-bar clustered bar with a constant line at 100% plus a card. | G-01 |
| Combo bars plus line (value plus count) | P12 | Native line and clustered column chart | (none) |
| Qualification mix split bar plus legend cards | P12 | Native 100% stacked bar plus cards | (none) |
| Top 10 opportunities | P12 | Native table with Top N filter | (none) |
| Seven compound KPI groups (Total, FTE, Non-FTE, %) | P13 | Native new Card visual (several callouts), or a native matrix styled as cards. Candidate: HTML Content Lite. | Dense. Verify that it fits at about 300 px per group. |
| Deal × workstream RAG matrix with rounded chips and two-line column headers (deal plus Deal Value) | P14 | Native matrix with conditional background plus a status text measure | Rounded chips are not native (rectangular cell fill). A two-line header needs a model-derived deal label (D-08). |
| RAG movement journey (coloured dots connected per workstream across months) | P14 | Candidate Deneb (layered rule plus point marks), justified because a native line chart cannot colour points by category per row. Native fallback: matrix with coloured circle icons, without connectors. | G-01 |
| Penetration matrix with function group cells ("14% of VOIS cost") | P15 | Native matrix (Function > Category rows; OpCo columns; highlighted VOIS Share rows via conditional format) | Second-line subtitle in the group cell needs a model-derived label |
| Nav dropdown flyout with dimmed overlay | Global | Native shapes, buttons, and bookmarks (option A) or removed (option B) | See I-02 |
| Welcome greeting and access summary | P01 | Native card with DAX text | D-04 |

No visual in the deck requires a third-party visual to satisfy its analytical purpose. Deneb is proposed only for the P11 bullet and the P14 RAG journey. HTML Content Lite is optional, only for styled commentary and KPI cards. Each has a native fallback.

### 7.2 What Power BI cannot reproduce exactly

- Gradient fills on selected pills, ribbons, the Overall Performance banner (slide 18), and the footer strip. design-taste forbids unapproved gradients and specifies solid #D70265, so use solid fills. The footer gradient can stay as part of the background image.
- Rounded status chips inside matrix cells. Cell fills are rectangular.
- Hatched "future period" cells.
- Vertically merged, coloured row-group cells (P04, P15).
- Glassmorphism on the welcome card. This is baked into `landing-background.png`, so it reproduces as long as text stays aligned to the baked card.
- Mixed fonts and weights inside one native text run beyond what the textbox supports. The two-colour title ("Section | Subject" with the subject in red) can be done in a native textbox with rich text.
- Soft drop shadows: native visual shadows are approximate.
- A hover-open navigation menu. Power BI has no hover trigger, so it would be click-to-open.

### 7.3 Theme implications

- Theme colours: dataColors and the structural palette come from design-taste §3. The deck also uses colours outside that palette: #E90233, #A801A3, #F82067, #ECF2FA, #FFCDD6, #DD094C, #D6035C, #D50669, #C20565, #FAE6ED, plus gradient stops. These are not to be added (design-taste §3: "Use only colours present in the approved wireframe" conflicts with the shorter §3 list. See Q-19).
- The lavender "Pending" (P04), "N/A" / "Pending" (P09), and "Completed / On Track" (P14) fills are not in design-taste's status surface list (Q-19).
- Fonts: Segoe UI (Regular, Semibold, Bold) and Calibri are both available in Power BI.
- Font size units: design-taste lists sizes in px (body 12, nav 11, KPI value 26, page title 32). Native deck text is mostly 7–8 pt on a 13.333 in slide, which is about 17–20 canvas px, and the mockup screenshots are similar. Read literally as canvas px, design-taste text would show at about 9.7 px on a 1920 px screen (Fit to page, 0.81 scale) and about 7 px at 1366. That would break the minimum-size rule. The deck sizes match design-taste numbers only if those numbers are read as Power BI points. See Q-08 (blocking for PBIR, not for G1).
- Backgrounds: use `page-background.png` (1844 × 853, scaled about 1.28×) as the page wallpaper on report pages, and `landing-background.png` on P01. Both are decorative and should be marked decorative. The top bar shadow in `page-background.png` must line up with the header. Text in the deck's landing card sits on the baked glass panel, so keep the card text within about 577–1740 px horizontally and 360–880 px vertically.

### 7.4 Density and canvas checks against design-taste

- Every designed page fits within 2360 × 1090 without page scroll. P05 shows an intra-matrix horizontal scrollbar.
- Major visual regions per page (excluding shell, slicers, footer): P02 = 9 (7 cards + table + commentary), which exceeds the limit of 8. Counting the KPI card row as one region brings it to 3. P13 has 7 KPI groups in one row, within the limit of 8 per row.
- Right commentary panel widths vary: about 440 px (P02), 573 px (P09, P11–P15), about 550 px (P06), and about 435 px (P03). design-taste asks for consistent width: 1740/20/560 for standard, about 520 for Horizon 2, and about 580 for New Deal. Use design-taste values.
- Many commentary panels in the deck are empty (P08 Strategic Comments, P09, P11–P15). Their content source is undefined (D-02).

---

## 8. Accessibility notes

| ID | Issue in deck | Evidence | Requirement |
|---|---|---|---|
| A-01 | Status shown by colour-only dots | P07 Key Metrics Summary; P06 theme tables (dot without label); P14 RAG journey dots | design-taste §3/§10: pair with a label or icon |
| A-02 | Amber text on white or pale amber | "Caution" labels, Neutrals 596, amber values on P08. #FD9C01 on #FFFFFF = 2.11:1; on #FFF1CC = 1.88:1. | Below 4.5:1. Use #1D2C79 text on a status fill, with the colour on an icon or chip border. |
| A-03 | Bright green text | #00B050 on white = 2.87:1 | Fails for normal text. #088F5A on white = 4.13:1, which is also below 4.5 for small text. |
| A-04 | Grey "Not Available" text | #B3B3B3 on #FFFFFF = 2.10:1; on #ECECEF = 1.78:1 | Use dark text on the neutral fill |
| A-05 | Red text on pale red | #E00217 on #FADDDD = 3.93:1 | Below 4.5 for small text |
| A-06 | Passing pairs (for reference) | #1D2C79 on all pale status fills ≥ 9.7:1. White on #D70265 = 5.14:1. #536EAE on white = 4.99:1. #536EAE on #ECF2FA = 4.43:1 (borderline; the unselected pill fill should follow design-taste #FFF7FB = 4.74:1). | (none) |
| A-07 | Very small text in screenshots | YTD/MTD sub-strips on P11 and P13, matrix values on P11–P13 | Enforce the minimum size once Q-08 is resolved |
| A-08 | Red/green-only heatmaps | P05, P07, P08, P09, P10 | Add legend plus icon or label, or rely on the value plus a direction arrow |
| A-09 | Icon-only controls | Home, KPI "i", user icon, Show Filters switch | Alt text and button tooltips |
| A-10 | Tab order | Header → filters → KPIs → analysis → commentary → footer (design-taste §10) | Set per page in the Selection pane |
| A-11 | Decorative backgrounds | Both PNGs | Mark decorative. No essential text inside them; the deck complies. |
| A-12 | Focus state | Not shown in the deck | 2 px #536EAE outline (design-taste). Native focus outline is Power BI-controlled, so a manual check is needed. |

Manual checks needed in Desktop: keyboard navigation through bookmarks and buttons, screen-reader alt text, high-contrast mode, and readable text at Fit to page on 1366 × 768.

---

## 9. Open questions and dependencies

### 9.1 Questions (B = blocks G1 or the architect's scoping, NB = non-blocking for G1)

| ID | Question | Affects | Owner | Blocking |
|---|---|---|---|---|
| Q-01 | Is "Business Performance \| Key Metrics" (slides 2, 26, 27; design-taste template 2) the landing page of the 360° VOIS Scorecard section? Or is it an additional page beyond the 13 in StartYourProject? | Page count, P02 | User via orchestrator | B |
| Q-02 | Is "Service Tower Delivery" (slide 18, under Customer Centricity) in scope? It is not in the 13-page list or the design-taste templates, and part of its subtitle is covered by a magenta shape. | P10 | User | B |
| Q-03 | Should Exceptions Report, VOIS Story, and the Operating Model Simplicity / Be Unrivalled / Partnership Success nav sections exist? The nav shows them but no design exists. Disabled-state nav, or omit? Also, should VOIS Goals appear in the 360° menu? | Nav, page count | User | B for nav scope |
| Q-04 | Help & Support has no design. Should it be derived from the shell plus the P05 dictionary pattern, or is a design to be supplied? | P16 | User | NB |
| Q-05 | Which page does "Start Here" open? | P01 | User | NB |
| Q-06 | On Detailed View, does selecting a single pillar filter the 5 panels (others go blank) or show one enlarged panel? | P03 | User | NB |
| Q-07 | What does the FY / Survey toggle change on NPS (period grain only, or visuals)? What triggers the "with matrix" (17) versus "without matrix" (16) layout? Which is the target, slide 15 or slide 17? | P09 | User / architect | B (survey grain affects the model) |
| Q-08 | Are design-taste font sizes Power BI points or canvas px? | All PBIR text | User | NB for G1, B for PBIR |
| Q-09 | Should the breadcrumb sit above the title (deck) or below it (design-taste §9 text)? | Shell | User | NB (design-taste governs by default) |
| Q-10 | Should "C2 General" classification text appear on all pages? It appears only on slide 6. | Footer | User / business | NB |
| Q-11 | What filters go in the Penetration "Show Filters" panel? | P15 | User | NB |
| Q-12 | Which drill-through targets are wanted? None are designed. | Global | Architect / user | NB |
| Q-13 | Is "Customers" a dropdown or a search box (no chevron on slides 16–21)? | Slicers | User | NB |
| Q-14 | Should there be a global Reporting Month selector? Only P14 shows one; other pages display "Jul-26" or "Aug-26" as values. What is the default (latest complete month)? | All pages, model | Architect | B |
| Q-15 | Deal slicer: single-select with which default? The deck shows "All" while displaying one deal. | P14 | Architect | NB |
| Q-16 | "At Risk" appears with both amber and red fills on P14. What are the five RAG states and their colours? | P14 | Architect | B (KPI/status semantics) |
| Q-17 | Service tower names: are CFST/CARE/TVOIS/BVOIS (P07 detailed) and Business VOIS/CARE/TVOIS/Corporate Functions (P07 trend) the same dimension as Service Line? | P07, P10, model | Architect | B |
| Q-18 | Promoters/Neutrals/Detractors use status green/amber/red in the deck, but design-taste restricts status colours for categories. Which wins? | P09 | User | NB |
| Q-19 | design-taste §3 says both "use only colours present in the approved wireframe" and lists a short palette. The deck uses additional pinks and lavenders and gradients. Is the §3 list exhaustive? | Theme | User | NB |
| Q-20 | Centre/country columns (Albania … Brazil) versus "Area" (RLS). Are Centre, Country, and Area the same hierarchy? | P05, RLS | Architect | B |

### 9.2 Model and DAX capabilities the design depends on (for the architect, not implemented here)

| ID | Capability | Pages |
|---|---|---|
| D-01 | A KPI-as-rows structure: KPI dimension (name, pillar, domain, theme, category, type of metric, unit, directionality, definition, logic) and actual/target facts by KPI, month, and org/customer grain, with dynamic formatting | P02–P08, P11, P15 |
| D-02 | Commentary source (text, title, type, status, scope, period) | P02, P03, P06–P15 |
| D-03 | Refresh timestamp | P03–P15 |
| D-04 | User display name and authorised Area/Service. RLS-sensitive; no real mappings may be committed. | Header, P01 |
| D-05 | Fixed leading columns plus a dynamic column group pattern | P05 (also P07 grouped tower columns) |
| D-06 | Field parameters / KPI selector for Key Metric and Select KPI, and €M/% unit switching | P07, P09–P13 |
| D-07 | Relative time window (Last 6/12/All) and FY YTD / quarter periods | P02, P04 |
| D-08 | Deal attributes (value or "POC" label) and workstream RAG history by month | P14 |
| D-09 | Status measures returning a state label plus colour key for each status vocabulary in §6.1 | Most pages |
| D-10 | NPS response-level or aggregated counts by service line, customer, FY, and survey | P09 |
| D-11 | Pipeline opportunities with qualification status, value, OpCo, service line, and stage ("Predesign", "Won") | P12 |
| D-12 | Revenue by revenue model × FTE/Non-FTE, with target | P11, P13 |
| D-13 | Spend and FTE share by function × paying entity | P15 |

### 9.3 Governance dependency

| ID | Issue | Owner | Blocking |
|---|---|---|---|
| G-01 | Tenant and project approval status for Deneb and HTML Content Lite is unknown. Native fallbacks are listed in §7.1. | User via orchestrator | NB (native-first path available) |
| G-02 | No source data in `data/`, so design feasibility against real fields could not be checked | Architect / user | B for model scoping, NB for this inventory |

---

## 10. Advice to the architect (consultative)

1. Plan about 15 physical pages: P01–P15, plus P16 Help if confirmed. Q-01 to Q-03 decide the final count. Use separate pages for every menu-level entry. Use bookmarks only where the layout changes inside a page: Centre Matrix/Dictionary, Horizon 2 CSM/VOE and overview/detail, Service Tower three views, New Deal two views, and the Penetration filter panel.
2. Use native slicers and field parameters for every toggle that only changes data: period tabs, pillar tabs, KPI category, time window, Key Metric, unit, and matrix row dimension. This keeps the bookmark count around 26–30.
3. Replace the hover dropdown navigation with click navigation plus a sub-page pill row. Otherwise the per-page bookmark count grows by 30–90.
4. Most pages are generic KPI-by-org-by-month views. A conformed KPI dimension and a KPI actual/target fact (D-01) would serve P02–P08 with one pattern. Domain-specific facts would serve NPS, pipeline, revenue model, deals, and penetration.
5. Resolve status vocabularies and per-KPI directionality before DAX (Q-16 and §6.1). The deck colours imply lower-is-better KPIs but do not define them.
