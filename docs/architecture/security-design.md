# VOIS Hub 2.0: Security Design (RLS)

| Item | Value |
|---|---|
| Status | Proposed for G1. Several behaviours are open questions (Q-43) and are not assumed. |
| Author role | `bi-architect` |
| Skill used | `rls-security-design` |
| Requirement | StartYourProject: "RLS / User Access Required? Yes. Access must respect the user's authorised Area and Service scope, with All access shown only where permitted." |

## 1. Protected scope

| Item | Value |
|---|---|
| Secured entities | Area (attribute of Centre) and Service (attribute of Service Line), pending Q-17 and Q-20 |
| Protected data | Rows of facts that carry Centre and/or Service Line keys |
| Not protected by RLS | Object visibility (no object-level security requested) |

## 2. Security grain

Security Access: **one row represents one user's authorisation for one Area scope and one Service scope.** `ALL` in either column means unrestricted on that axis. A user may have several rows.

Columns: user_principal_name, display_name, first_name, area_scope, service_scope. In Git these are **synthetic only**.

## 3. Identity

`USERPRINCIPALNAME()` in the Power BI Service. The display name and first name shown in the header and on P01 come from the mapping, not from the identity function (which returns the UPN). Real names and UPNs never enter Git.

## 4. Authorisation source

Unknown (Q-43). Candidates: a governed table in the enterprise source, an Entra ID group-based mapping, or a SharePoint list maintained by an owner. In development: `data/synthetic/synthetic_security_access.csv`.

## 5. Strategy and filter path

- Dynamic RLS, one role (for example "Scoped Access").
- Filter expressions on **Centre** (on Area) and **Service Line** (on Service) read the Security Access table directly. Security Access has **no relationships**, so there is no bidirectional security propagation.
- From Centre and Service Line the filter flows through single-direction relationships to KPI Result, NPS Survey Result, Revenue Result, and Pipeline Snapshot.
- A row with `ALL` on an axis passes every member on that axis.
- Combination semantics, **open (Q-43a)**: are a user's Area and Service authorisations independent (any authorised Area × any authorised Service) or paired (Service S only within Area A)? The proposal supports independent lists. Paired access needs a combined security key on facts and changes the model.
- Privileged access: users with `ALL`/`ALL` rows. Report authors and admins use workspace roles; workspace Admin/Member/Contributor roles bypass RLS, so viewers must be given Viewer access only.

## 6. Default behaviour

- Default deny: a user without a mapping row sees no secured rows, and the header shows "No access configured".
- Aggregate members ("VOIS Overall", "All Service Lines", "All Customers"), **open (Q-43b)**: should a restricted user see reported overall values? The proposal: aggregate members are visible only to users with `ALL` on that axis. Restricted users see their own members, and overall cells show an explicit "Not in your access scope" state.

## 7. Facts without a secured key, open (Q-43c)

| Fact | Carries Centre? | Carries Service Line? | Open question |
|---|---|---|---|
| KPI Result | Yes | Yes | None |
| NPS Survey Result, Revenue Result, Pipeline Snapshot | No | Yes | Is Area restriction irrelevant to these (visible to all area scopes), or must they be denied to area-restricted users? |
| Deal Status, Deal Financial Result | No | No | Are deals visible to all report users? |
| Penetration Result | No | No (Function pending Q-29) | Same |
| Commentary | No | No | Is commentary visible to all report users, even when it discusses an area or service outside their scope? |

Until answered, the model keeps these facts unfiltered by RLS (as the relationships imply), and this is reported as an open security exposure, not as an approved rule. **RLS cannot pass G5 or release while Q-43 is open.**

## 8. Test personas (synthetic)

| Persona | Mapping | Expected |
|---|---|---|
| SP-01 All Access | ALL / ALL | All rows, aggregate members visible, header "Area - All \| Service - All" |
| SP-02 Single Area | Area X / ALL | Only centres in Area X; aggregate centre member hidden (per Q-43b proposal) |
| SP-03 Single Service | ALL / Service Y | Only service lines in Service Y |
| SP-04 Area + Service | Area X / Service Y | Intersection on KPI Result |
| SP-05 Multi-entity | Two rows: Area X / ALL and Area Z / ALL | Centres in X and Z |
| SP-06 Unmapped | No row | No secured rows; "No access configured" |
| SP-07 Duplicate rows | Same row twice | Same as single row; no duplication of values |

Negative tests: SP-02 must not see Area Z; SP-03 must not see other services; SP-06 must not see any secured row; SP-02 must not see "VOIS Overall" values (if Q-43b proposal is approved).

## 9. Data-modeler handoff

Security Access table (hidden), one role with the two filter expressions, no relationships from Security Access, synthetic mapping covering the personas above. Display-name and access-summary measures are `dax-engineer` scope.
