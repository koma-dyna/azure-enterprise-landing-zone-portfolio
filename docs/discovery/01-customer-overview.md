# Customer Overview

**Project:** LAB01 — Enterprise Azure Landing Zone  
**Customer:** AlpenTech Manufacturing GmbH (fictional case study)  
**Status:** Discovery baseline — revised Cloud-first scenario

## Company profile

| Attribute | Details |
|---|---|
| Industry | Industrial manufacturing |
| Headquarters | Dornbirn, Austria (120 employees) |
| Branch | Vienna, Austria (30 employees) |
| Total employees | 150; expected to reach 200 within three years |
| IT team | 3 employees |
| Current platform | On-premises VMware vSphere, Microsoft 365 |
| Cloud target | Microsoft Azure |

## Business drivers

- Aging server hardware and approaching end of hardware support.
- Improve service availability, recovery capabilities and operational scalability.
- Reduce reliance on a company-operated data center.
- Modernize legacy applications and adopt managed cloud services where appropriate.

## Revised strategic direction

Management intends to move toward a **Cloud-first** operating model and retire the general-purpose on-premises data center within three years. Most corporate workloads should move to Azure or suitable SaaS services. Local infrastructure remains where required for autonomous production, site networking and other latency-sensitive or offline-critical functions.

The initial migration programme has a six-month target. Full data center retirement is a longer-term objective, not a commitment for the initial six months. Existing requirements for manufacturing continuity remain in force.

## Project scope

LAB01 covers discovery, cloud strategy, architecture, governance, and implementation and validation of a scaled Azure landing zone using Terraform. Actual production workload migrations, ERP modernization and physical infrastructure procurement are outside the implementation scope of this lab; they are assessed for the migration roadmap.

Two levels are maintained throughout the project:

| Enterprise design | Lab implementation |
|---|---|
| Architecture for 150–200 employees | Small, isolated demonstration environment |
| EUR 20,000 migration budget | EUR 10 monthly lab budget target |
| EUR 3,000 monthly cloud operating ceiling | Temporary resources, teardown after tests |
| Production availability requirements | Representative functional tests, not production SLA proof |

All company data, requirements and inventory in this case study are simulated. No real customer infrastructure has been assessed.
