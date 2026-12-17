# Phase 2 — Cloud Strategy & Planning

**Project:** LAB01 — Enterprise Azure Landing Zone  
**Status:** Open — working plan, not an approved architecture or cost estimate.

## Objective

Translate the discovery baseline into a justified Cloud-first adoption plan. Separate the enterprise target (150–200 users, EUR 3,000 monthly cloud ceiling) from the small laboratory implementation (EUR 10 monthly budget target). The EUR 20,000 migration budget remains a separate one-time constraint.

## Work breakdown

| Step | Task | Deliverable |
|---|---|---|
| 2.1 | Compare candidate services for each workload and identify validation gates. | Service decision matrix |
| 2.2 | Choose target Azure region(s), identity, resource organization and hybrid connectivity approach. | High-level platform decisions |
| 2.3 | Rightsize using measured or explicitly assumed utilization; identify licensing requirements. | Sizing and licensing assumptions |
| 2.4 | Estimate recurring and one-time costs; check both enterprise and lab budgets. | Cost model |
| 2.5 | Group dependencies into migration waves, with cutover and rollback gates. | Migration roadmap |
| 2.6 | Define lab deployment scope, acceptance criteria and unresolved decisions. | Approved planning baseline (simulated) |

## Step 2.1 — First decision exercise

Compare these four service pairs before final selection. For each, consider compatibility, offline operation, availability, administration and cost. An explicit local exception is acceptable if the cloud option fails a hard business requirement.

| Workload | Option A | Option B | Decision / justification |
|---|---|---|---|
| File services | Windows file server on Azure VM | Azure Files + Azure File Sync | TBD |
| SQL | SQL Server on Azure VM | Azure SQL Managed Instance | TBD; ERP compatibility and offline gate |
| Internal web app | Azure VM | Azure App Service | TBD; runtime and SQL dependencies |
| Remote desktop | RDS on Azure VM | Azure Virtual Desktop | TBD; production offline access and licensing |

## Initial migration-wave hypothesis (not approved)

| Wave | Scope | Gate |
|---|---|---|
| 0 | Landing zone, governance, identity and connectivity | Platform security, network and cost controls validated |
| 1 | Pilot non-critical corporate workload and monitoring | Dependency mapping, functional and rollback tests |
| 2 | File services and office remote access | Local data/access needs, performance, licensing and recovery verified |
| 3 | ERP, SQL and coupled application workloads | Vendor approval, autonomous production, cost and RTO/RPO demonstrated |
| 4 | Retire obsolete infrastructure and retain required local edge services | Customer acceptance and documented exceptions |

The first six months cover the initial migration programme; final retirement is a three-year objective. Exact dates and workload assignments depend on validation. Do not equate this roadmap with actual execution in LAB01.

## Cost model checklist

Use the official Azure Pricing Calculator (https://azure.microsoft.com/pricing/calculator/) and record pricing date, region, currency, SKU, hours, storage, requests, network egress, logs, backup, licences, support, tax assumptions and any discounts. Include WAN, local edge hardware and labour in the relevant enterprise cost categories. Do not assume discounts or free trial credits for the enterprise design. The lab budget is an alert target, not a hard spending cap.

## Completion criteria

- Each workload has an explained strategy, target candidate and validation gates.
- Estimated costs and assumptions are documented; budget gaps are escalated rather than concealed.
- Offline production and data residency are explicit design constraints.
- Migration waves, dependencies, risks, rollback and recovery criteria are recorded.
- Lab scope is affordable and separate from production design; actual provisioning begins in Phase 4 after architecture design.
