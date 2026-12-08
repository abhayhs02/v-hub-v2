# Power BI Design Taste: VOIS Hub 2.0

## Purpose

This document is the authoritative design standard for the VOIS Hub 2.0 Power BI report. The Visual Designer must follow it when creating or modifying report pages, themes, visual formatting, navigation, spacing, hierarchy, and overall look and feel.

The approved wireframe is the visual source of truth. Reproduce its structure and appearance as closely as Power BI permits. Shared rules such as canvas size, header, navigation, fonts, palette, margins, containers, and interaction states are defined once and apply to every report page. Duplicate and blank wireframe sheets are excluded.

> Measurement note: Pixel values below are implementation measurements estimated from the approved 2360 × 1090 wireframe. A tolerance of ±4 px is acceptable for small objects and ±8 px for large containers, provided alignment remains consistent.

---

## 1. Design direction

### Desired character

- Executive and application-like
- Modern, compact, and analytical
- Premium but restrained
- Data-dense without appearing crowded
- Consistent across scorecards, matrices, trends, commentary, and detailed analysis pages

### Design principles

- Maintain one persistent VOIS Hub application shell across all analytical pages.
- Use clear visual hierarchy: navigation, page heading, filters, summary KPIs, analysis, then commentary.
- Use white and pale-pink surfaces with magenta/red accents rather than heavy borders.
- Keep related visuals aligned to a shared grid with consistent gaps and container treatment.
- Use status colour only to communicate meaning, never as decoration.
- Keep the right-side strategic commentary panel visually stable on pages that use it.
- Preserve enough white space around dense tables and matrices to retain readability.

### Avoid

- Unapproved colours, gradients, fonts, icons, or visual styles.
- Dark page backgrounds, black containers, heavy shadows, or thick borders.
- Excessive rounded cards, decorative shapes, or inconsistent corner radii.
- Repeating global specifications separately for each page.
- 3D charts, gauges, doughnut charts, exploded pies, and decorative infographics.
- Unaligned titles, inconsistent padding, clipped labels, or crowded slicers.
- Redundant legends where labels can communicate the series directly.

---

## 2. Canvas and layout

### Preferred page size

- Width: **2360 px**
- Height: **1090 px**
- Aspect ratio: **236:109**, approximately **2.165:1**
- Page type: Power BI custom canvas
- Page background: white with the approved pale-pink VOIS wave/background artwork

### Global application shell

Apply these dimensions once to all standard analytical pages:

| Region | X | Y | Width | Height |
|---|---:|---:|---:|---:|
| Full canvas | 0 | 0 | 2360 | 1090 |
| Top navigation/header | 0 | 0 | 2360 | 96 |
| VOIS Hub logo area | 20 | 18 | 210 | 52 |
| Main navigation area | 245 | 14 | 1710 | 58 |
| User/access area | 1980 | 12 | 350 | 64 |
| Page heading band | 20 | 104 | 2320 | 118 |
| Main report content | 20 | 232 | 2320 | 818 |
| Bottom accent/footer strip | 20 | 1055 | 2320 | 18 |

### Layout system

- Grid: **12-column grid** inside the main report content area.
- Content width: **2320 px**.
- Standard column width: **approximately 176 px**.
- Standard gutter: **20 px**.
- Outer margins: **20 px** on left and right; **16–20 px** at the bottom.
- Section gaps: **20 px** horizontally and vertically.
- Visual gaps within a section: **12 px**.
- Gap between a title and subtitle: **4 px**.
- Internal container padding: **16 px** standard; **20 px** for commentary and large narrative cards.
- Align all major containers to the same left and right grid lines.
- Snap KPI cards in a row to equal height.
- Align section titles to the left edge of the section content, not the outer shadow or border.

### Common content splits

| Layout | Main analysis | Gap | Right panel | Use |
|---|---:|---:|---:|---|
| Standard with commentary | 1740 px | 20 px | 560 px | NPS, revenue, pipeline, new deal, penetration |
| Wide analysis | 2320 px | N/A | N/A | Centre analysis, historical matrix, goal pages |
| Summary plus comparison | 600 px | 20 px | 1700 px | Service Tower detailed/trend/commentary |
| Four equal sections | 565 px each | 20 px | N/A | KPI group or commentary columns |
| Three equal sections | 760 px each | 20 px | N/A | VOIS goals and three-pillar comparison |

### Density

- Preferred density: compact and executive, with clear grouping.
- Maximum major visual regions: **8 per page**, excluding the global header, page title, slicers, and footer.
- Maximum KPI cards in one row: **8**.
- Avoid vertical scrolling. All primary content must fit within the 2360 × 1090 canvas.
- Use tooltips or drill-through for supporting detail rather than extending the page.

---

## 3. Color system

Use only colours present in the approved wireframe.

### Primary colour

- Vodafone red: **#E60000**

### Secondary colours

- Bright red: **#FF0000**
- VOIS magenta: **#D70265**
- Deep magenta: **#AC019E**
- Commentary purple: **#8E0084**
- Deep navy: **#1D2C79**
- Indigo: **#3A3998**
- Muted blue: **#536EAE**

### Background colours

- Page background: **#FFFFFF**
- Container background: **#FFFFFF**
- Elevated/pale surface: **#FFF7FB**
- Light pink band: **#FCE8F3**
- Matrix alternate/light emphasis: **#FBEAF4**
- Neutral separator: **#E8E8EE**
- Soft grey surface: **#F5F5F7**

### Status colours

- Positive / On Track: **#088F5A**
- Positive highlight used in the wireframe: **#00B050**
- Warning / Caution / At Risk: **#FD9C01**
- Negative / Attention Needed: **#E00217**
- Critical red: **#FF0000**
- Neutral / Not Available: **#B3B3B3**
- Informational / selected blue: **#536EAE**

### Status surface colours

Use pale fills with dark/readable text:

- Positive fill: **#DDF5E8**
- Warning fill: **#FFF1CC**
- Negative fill: **#FADDDD**
- Neutral fill: **#ECECEF**
- Informational fill: **#E8ECF7**

### Color restrictions

- Use red or magenta for selected navigation, page-title emphasis, and key accents.
- Use navy/indigo for labels, axes, matrix text, and non-selected headings.
- Use deep magenta/purple for section headings and commentary headings.
- Do not use status colours for ordinary categories.
- Do not rely on red and green alone; pair status colour with an icon, label, or shape.
- Do not introduce additional category colours without an approved wireframe update.

---

## 4. Typography

### Preferred fonts

- Primary: **Segoe UI**
- Commentary text: **Calibri**
- Fallback: **Arial**

### Type hierarchy

| Element | Font | Size | Weight | Colour |
|---|---|---:|---|---|
| Welcome title | Segoe UI | 48 px | Semibold | #1D2C79 with red emphasis |
| Page title | Segoe UI | 32 px | Semibold | #1D2C79; final subject in #E60000 or #FF0000 |
| Page subtitle | Segoe UI | 14 px | Regular | #536EAE |
| Breadcrumb | Segoe UI | 12 px | Regular/Semibold active | #536EAE / #1D2C79 |
| Section title | Segoe UI | 18 px | Semibold | #AC019E or #1D2C79 |
| Section subtitle | Segoe UI | 12 px | Regular | #8E0084 or #536EAE |
| KPI value | Segoe UI | 26 px | Bold | #1D2C79 or status colour |
| KPI label | Segoe UI | 12 px | Semibold | #3A3998 |
| Visual title | Segoe UI | 16 px | Semibold | #1D2C79 |
| Body text | Segoe UI | 12 px | Regular | #1D2C79 |
| Table/matrix header | Segoe UI | 11 px | Semibold | #1D2C79 |
| Table/matrix values | Segoe UI | 10–11 px | Regular | #1D2C79 |
| Navigation item | Segoe UI | 11 px | Semibold | #1D2C79; selected #E60000 |
| Slicer label | Segoe UI | 11 px | Semibold | #536EAE |
| Slicer value | Segoe UI | 12 px | Semibold | #1D2C79 |
| Commentary heading | Calibri | 15 px | Bold | #8E0084 or #AC019E |
| Commentary body | Calibri | 12 px | Regular | #1D2C79 |
| Annotation/footnote | Segoe UI | 9–10 px | Regular | #536EAE |

### Typography rules

- Use sentence case for visual titles and labels.
- Use title case only for page titles, navigation, and major section tabs.
- Use uppercase sparingly for compact category ribbons such as REVENUE & GROWTH.
- Keep KPI values on one line.
- Use no more than two font weights within one visual.
- Keep commentary in Calibri and all other report text in Segoe UI.
- Avoid italic body text.
- Use ellipsis only when a tooltip exposes the complete value.

---

## 5. Containers and surfaces

### Card style

- Corner radius: **10 px** standard; **18 px** for pill controls.
- Border: **1 px #E8E8EE** or no border where the magenta edge provides separation.
- Accent border: **4 px #D70265** on the left for major analytical and commentary containers.
- Shadow: subtle, **0 px X / 2 px Y / 8 px blur**, approximately **12% black**.
- Background: **#FFFFFF**.
- Internal padding: **16 px**; use **20 px** for narrative/commentary panels.

### Section style

- Major sections use a white container over the pale-pink page surface.
- Section title starts 16 px from the left and 14 px from the top.
- When a section has an icon, use a **28 × 28 px** magenta icon tile followed by an **8 px** gap.
- Category ribbons use a magenta capsule with white text, approximately **220–320 × 34 px** depending on label length.

### Visual framing

- Charts and matrices should sit inside their parent section without an additional heavy frame.
- Use a **1 px #E8E8EE** divider between tightly related subregions.
- Commentary panels should use a stronger magenta left rule and remain visually distinct.
- Avoid double borders around a visual and its container.

---

## 6. KPI cards

### Structure

- KPI title at top-left.
- Primary value below the title, left-aligned.
- Comparison or target on the same baseline or directly below the primary value.
- Variance shown with an arrow/icon and signed value.
- Optional micro-trend or sparkline aligned to the bottom of the card.
- Status indicator at the right or below the value, depending on card width.

### Standard measurements

- Small KPI card: **270 × 112 px**.
- Medium KPI card: **360 × 122 px**.
- Large summary card: **430 × 130 px**.
- Internal padding: **14 px**.
- Gap between KPI cards: **12 px**.
- Icon: **24–28 px**.
- Sparkline region: minimum **100 × 32 px**.

### Rules

- All cards within the same row must have equal height.
- Use no more than one main value and two supporting values per card.
- Use status colour on the variance, status label, or icon only.
- Zero, blank, and unavailable values must have deliberate display states.
- Use compact number formatting such as €2,487M, 97.2%, or 3.84K.
- Maintain consistent decimal precision for comparable KPIs.

---

## 7. Charts

### Preferred chart types

- Clustered bar charts for service line and customer comparisons.
- 100% stacked columns for NPS promoter/passive/detractor distributions.
- Line charts for historical and monthly trends.
- Combo chart only where target and actual require different mark types.
- Heatmap/matrix for cross-dimensional KPI performance.
- Bullet/progress comparison for plan alignment.
- Sparklines for compact KPI trend context.

### Discouraged chart types

- 3D charts.
- Pie and doughnut charts unless explicitly added to the approved wireframe.
- Gauges and speedometers.
- Treemaps for precise comparisons.
- Radar charts.
- Charts with more than six simultaneous series.

### Chart formatting

- Axes: Segoe UI, **10–11 px**, #536EAE; start quantitative axes at zero where appropriate.
- Axis titles: omit when the visual title and unit make the measure clear.
- Gridlines: **1 px #E8E8EE**, horizontal only unless vertical lines are essential.
- Data labels: **10–11 px**, #1D2C79; show only where readable.
- Legends: top or bottom, horizontally aligned; **10 px**.
- Tooltips: white background, 10 px radius, 16 px padding, title plus necessary measures only.
- Titles: **16 px Semibold**, left aligned.
- Series colours: use only the approved palette and keep the same metric mapped to the same colour across pages.
- Trend lines: **3 px** for the primary series and **2 px** for supporting series.
- Markers: **5–7 px**.

---

## 8. Tables and matrices

### Header style

- Header height: **38 px**.
- Background: **#FCE8F3** or white with a magenta underline.
- Text: Segoe UI **11 px Semibold**, #1D2C79.
- Alignment: left for text; right for numeric values; centre for status and month fields.

### Row style

- Standard row height: **34 px**.
- Dense row height: **28 px**, minimum.
- Body text: Segoe UI **10–11 px**, #1D2C79.
- Use subtle alternate-row shading only for wide matrices.
- Category/group rows may use pale pink and semibold text.

### Conditional formatting

- Use pale green, amber, red, neutral grey, and informational blue fills.
- Use icons or labels together with colour.
- Use heatmap intensity only where higher/lower performance meaning is consistent.
- Keep text contrast at least 4.5:1.
- Avoid full-saturation status fills across entire rows.

### Totals and subtotals

- Total row: **36 px**, Semibold, pale-pink background, top border **2 px #D70265**.
- Subtotal row: Semibold with a **1 px #E8E8EE** top divider.
- Do not show redundant subtotals.
- Keep grand totals fixed at the bottom where the visual supports it.

---

## 9. Filters and navigation

### Filter experience

- Primary slicers sit in the page heading/filter band.
- Standard slicer size: **250 × 58 px**.
- Compact slicer size: **180 × 52 px**.
- Gap between slicers: **12 px**.
- Label appears above the chosen value or at the left within the control.
- Dropdown background: white; border: **1 px #E8E8EE**; radius: **6 px**.
- Default selection: All, unless the business requirement defines another default.
- “Last Refreshed” is displayed as non-interactive metadata using #536EAE.

### Navigation style

- Persistent top navigation on every analytical page.
- Selected primary navigation item: red text with a **3 px red underline**.
- Non-selected navigation: #1D2C79.
- Breadcrumb sits below the page title; current page is Semibold.
- Page-level tabs use pill controls.
- Standard tab height: **34 px**.
- Selected tab: #D70265 fill with white text.
- Non-selected tab: white or #FFF7FB fill with #536EAE text.

### Bookmark behavior

- Use bookmarks for switching page-level views such as Detailed View, Trend View, Commentary View, FY/Survey, CSM/VOE, and Summary/Financial Overview.
- Preserve slicer selections unless a reset is explicitly required.
- Hide inactive groups completely to prevent overlapping interactions.
- Keep selected-tab state synchronized with the displayed visual group.

### Selected and hover states

- Selected: magenta/red fill or underline with white or red text, following the control type.
- Hover: pale-pink fill, approximately **#FCE8F3**, with the existing text colour retained.
- Pressed: use a slightly darker approved magenta.
- Disabled: #ECECEF background and #B3B3B3 text.

---

## 10. Accessibility

- Minimum contrast: **4.5:1** for normal text and **3:1** for large text and meaningful graphic elements.
- Colour-blind safety: never use colour as the only indicator; pair it with labels, icons, or patterns.
- Minimum font size: **10 px** for data and annotations; **11 px** preferred for interactive controls.
- Keyboard/navigation: assign logical tab order from header to filters, KPIs, analysis, commentary, and footer.
- Alternative text: required for every chart, image, icon button, navigation button, and decorative background that conveys meaning.
- Decorative images should be marked decorative where possible.
- Focus state: visible **2 px #536EAE** outline.
- Do not place essential text inside background images.

---

## 11. Interaction behavior

- Cross-filtering: enabled within related analytical sections; avoid dimming unrelated navigation and commentary panels.
- Drill-through: use for KPI, customer, service line, centre, and deal detail where supported.
- Tooltips: use concise report-page tooltips for definitions, target, actual, variance, period, and status.
- Bookmarks: use for view toggles and show/hide panels.
- Show/hide panels: use for KPI dictionary, supporting definitions, and secondary filters.
- Reset behavior: provide one reset control in the global shell or page heading; restore default slicers and the default view tab.
- Buttons must use consistent hover, selected, disabled, and pressed states.
- Clicking a pillar, category, KPI, or deal should navigate or filter only where the wireframe signals that interaction.

---

## 12. Responsive and screen considerations

### Primary consumption device

- Desktop: primary
- Laptop: supported through Power BI Fit to page
- Tablet: viewing supported, editing not targeted
- Mobile: use a separately authored mobile layout if required; do not compress this canvas automatically

### Target resolution

- Authoring canvas: **2360 × 1090 px**.
- Optimized for widescreen desktop and laptop displays using Fit to page.
- Minimum recommended viewing viewport: **1366 × 768** with browser and Power BI chrome minimized where possible.

### Scaling rules

- Maintain uniform scaling; do not independently stretch width or height.
- Keep the header, page-title band, and commentary panel proportions fixed.
- Do not reduce body text below 10 px equivalent.
- At smaller viewports, prioritize Fit to page rather than scrolling.
- Create a separate phone layout rather than rearranging the desktop canvas.

---

## 13. Approved visual references

The approved wireframe is the source of truth for composition, content hierarchy, palette, navigation, containers, and page-specific arrangements.

### Reference asset register

| Asset | Status | Use as reference for | Do not copy |
|---|---|---|---|
| VOIS HUB 2.0 - Working File.pptx | Approved | Full visual direction, layout, navigation, colours, typography hierarchy, page templates, chart placement, commentary panels, status treatment | Duplicate sheets, blank slides, placeholder data, temporary names, and dates |
| design-taste (1).md | Superseded by this completed file | Section structure and governance purpose | “To be completed” placeholders |

### Distinct page templates to preserve

Duplicate pages showing the same template or alternate data state are not separate design standards.

1. **Welcome / access page**
   - Full-bleed approved VOIS artwork.
   - Central welcome card approximately **1040 × 380 px**.
   - Primary Start Here button approximately **260 × 56 px**.

2. **Executive key metrics page**
   - Top row of compact KPI cards.
   - Lower matrix/table region.
   - Right commentary column approximately **520–560 px** wide.

3. **360° Scorecard detailed/time view**
   - Pillar-tab row below the title.
   - Summary cards above a wide matrix or grouped KPI panels.
   - Legend positioned along the bottom of the analytical area.

4. **Centre Level Analysis**
   - Full-width matrix for KPI comparison by centre/service.
   - KPI dictionary mode uses a wide three-column table: KPI, Definition, Logic.

5. **Horizon 2 KPI pages**
   - Domain tabs below the title.
   - Two-column or three-column KPI grouping area.
   - Strategic Summary panel approximately **520 px** wide where shown.

6. **Service Tower Performance Levers**
   - Left Key Metrics Summary panel approximately **600 px** wide.
   - Right analytical area approximately **1700 px** wide.
   - Three bookmark tabs: Detailed View, Trend View, Commentary View.

7. **VOIS Goals**
   - Three equal pillar cards in the upper analysis region.
   - Strategic Comments container spans the width below.

8. **Customer NPS**
   - KPI summary row directly below filters.
   - Chart row with By Service Line, By Customers, and Timeline View.
   - Performance matrix below where the selected mode requires it.
   - Right Strategic Summary panel approximately **560 px** wide.

9. **Revenue and financial metrics**
   - Category ribbon above KPI groups.
   - KPI summary row followed by service line chart, plan/customer chart, and timeline.
   - Performance matrix below.
   - Strategic Summary panel on the right.

10. **Sales Pipeline Metrics**
    - KPI cards grouped into Pipeline Scale, Pipeline Momentum, and Deal Value.
    - Distribution charts and qualification mix in the middle row.
    - Performance matrix and Top 10 Opportunities in the lower row.
    - Strategic Summary panel on the right.

11. **FTE and Non-FTE Based Revenue**
    - Revenue model KPI row.
    - By Service Line, By Customer, and Timeline View charts.
    - Revenue Model Performance Matrix below.
    - Unit toggle such as €M / % uses the standard pill-tab treatment.

12. **New Deal View**
    - Page-level tabs for Summary and Financial Overview.
    - Right Deal Commentary panel approximately **580 px** wide.
    - Summary mode uses a wide workstream status matrix.
    - Financial mode uses selected-deal KPI cards, workstream status, financial table, and RAG movement journey.

13. **VOIS Penetration**
    - Wide penetration/share matrix in the main left region.
    - Right Strategic Commentary panel approximately **560 px** wide.
    - Optional Show Filter toggle uses the standard switch/button state.

---

## 14. Existing brand requirements

- Logo rules: use the approved VOIS Hub logo from the wireframe; keep original proportions; do not recolour or distort it.
- Logo clear space: minimum **16 px** on every side.
- Corporate colours: only the palette defined in Section 3.
- Legal/footer requirements: retain the classification/footer treatment shown in the approved source where required by Vodafone policy.
- Confidentiality marking: use the approved classification text, such as C2 General, when required.
- Mandatory disclaimers: include only where supplied by the business or legal owner.
- Powered by DAIS: preserve on applicable pages using the same placement and hierarchy as the wireframe.

---

## 15. Final visual acceptance checklist

Before handoff, confirm:

- [ ] Canvas is exactly 2360 × 1090 px.
- [ ] Duplicate and blank reference sheets were not treated as separate templates.
- [ ] Layout follows the 12-column grid and approved global shell.
- [ ] Header, navigation, title band, and user/access area remain consistent.
- [ ] Typography uses Segoe UI, with Calibri only for commentary.
- [ ] Colours come only from the approved palette.
- [ ] KPI cards use consistent dimensions, padding, value hierarchy, and status treatment.
- [ ] Visuals align to shared edges with 20 px major gaps and 12 px internal gaps.
- [ ] Tables and matrices use the approved header, row, total, and conditional-formatting styles.
- [ ] Right-side commentary panels are consistent in width and framing.
- [ ] Filters and bookmark tabs show clear selected and hover states.
- [ ] Loading, blank, unavailable, and error states are intentionally designed.
- [ ] Colour is not the only status indicator.
- [ ] Minimum font size and contrast requirements are met.
- [ ] Tooltips, drill-through, cross-filtering, and reset behaviour are consistent.
- [ ] No unapproved colours, fonts, charts, icons, gradients, or decorative elements were introduced.
- [ ] The result matches the approved wireframe as closely as Power BI permits.
