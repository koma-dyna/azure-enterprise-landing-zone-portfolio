# Business and Technical Requirements

**Customer:** AlpenTech Manufacturing GmbH (fictional)  
**Status:** Case-study requirements; proposed additions identified below.

## Requirements baseline

| ID | Requirement |
|---|---|
| BR-01 | Adopt Cloud-first for corporate workloads and aim to retire the general-purpose on-premises data center within three years. |
| BR-02 | Complete the initial migration programme within six months; confirm achievable wave scope during planning. |
| BR-03 | Migration budget: EUR 20,000. |
| BR-04 | Cloud operating budget: maximum EUR 3,000 per month. |
| BR-05 | Support growth from 150 to 200 employees over three years. |
| BR-06 | Customer data must remain within the EU; validate residency for data, backups, logs and each selected service. |
| BR-07 | Maintenance window: Sunday, 00:00–06:00, Austrian local time. |
| BR-08 | Manufacturing equipment remains on-premises; production must continue during loss of internet connectivity. |
| BR-09 | Current legacy ERP supports Windows Server and Microsoft SQL Server; exact vendor compatibility and support terms must be verified. |
| BR-10 | Improve resilience and reduce dependency on aging hardware. |

## Business continuity targets

| Workload | RTO | RPO |
|---|---|---|
| ERP / SQL | 1 hour | 15 minutes |
| Active Directory | 2 hours | 1 hour |
| File services | 4 hours | 1 hour |
| Remote Desktop | 2 hours | 1 hour |
| Internal web application | 8 hours | 24 hours |
| Monitoring | 24 hours | 24 hours |

RTO is the target time to restore service after disruption. RPO is the maximum acceptable time span of lost data. Targets are customer requirements, not verified capabilities. Clarify recovery targets for DHCP, printing and OT and distinguish local host failures, site failures and WAN outages.

## Proposed design requirements (to validate)

| ID | Requirement |
|---|---|
| DR-01 | Provide independent internet paths with automatic WAN failover for cloud-dependent office workloads. Dual internet alone does not satisfy full offline production requirements. |
| DR-02 | Preserve local authentication, DNS and production-critical functions for the required offline period. |
| DR-03 | Prefer managed cloud services when compatibility, security, cost and operational benefits justify them. |
| DR-04 | Implement least privilege, workload segmentation, controlled administrative access and secure secrets management. |
| DR-05 | Implement independent backups, recovery tests, monitoring and incident response. |
| DR-06 | Use repeatable Terraform deployments, documented naming/tagging rules and cost monitoring. |

## Questions awaiting clarification

- Which production transactions must work offline, for how long, and how should they reconcile after connectivity returns?
- Which users, departments and sites require each application? What data classifications and access rules apply?
- Which ERP versions, SQL features and external integrations are supported on the proposed target platforms?
- Does the migration budget include new edge hardware, WAN links, licensing, consulting and staff time? Does the monthly ceiling include SaaS and network charges?
- What are the required backup retention, encryption, audit and contractual compliance controls?

## Laboratory constraints

The lab targets EUR 10 per month (budget alert, not a hard cap). Enterprise costs and lab costs are assessed separately. Use isolated synthetic resources; no changes to the employer's tenant-level settings or unrelated resources. Deployment requires authorization within the dedicated lab scope. Expensive services can be documented or tested briefly after a cost check rather than kept running.
