# Risk Register

**Customer:** AlpenTech Manufacturing GmbH (fictional)  
**Status:** Preliminary qualitative assessment — scores and owners are proposed, not customer-approved.

## Scoring method

Likelihood (L) and Impact (I) are each scored from 1 (low) to 5 (high). Score = L × I. Bands: 1–3 Low; 4–7 Moderate; 8–14 High; 15–25 Critical. Scores are illustrative planning estimates, not measured probabilities. Residual risk must be reassessed after mitigation.

| ID | Risk | L | I | Score | Proposed mitigation | Proposed owner |
|---|---|---:|---:|---:|---|---|---|
| R01 | Aging ESXi hosts; hardware support expires in six months | 4 | 4 | 16 | Rightsize; compare supported replacement and hypervisor options; procure sufficient temporary/local capacity for required workloads. | IT Lead |
| R02 | Potential shared SAN single point of failure | 3 | 5 | 15 | Verify redundant paths/controllers/power; plan resilient storage and independent recovery copies. | Infrastructure Lead |
| R03 | Single internet link at each site | 4 | 5 | 20 | Diverse ISPs and paths; FortiGate WAN failover; test both-link outage. | Network Lead |
| R04 | ERP/SQL single points of failure | 3 | 5 | 15 | Assess supported application/database HA and replication; test recovery against RTO/RPO. | Application Owner |
| R05 | Loss of HQ data center | 2 | 5 | 10 | Independent off-site backups, supported Azure DR design, recovery runbooks and exercises. | IT Lead |
| R06 | Cloud-first migration breaks autonomous production | 4 | 5 | 20 | Define and validate local offline operation; gate ERP/SQL migration; retain local exception if necessary. | OT / Application Owner |
| R07 | Ransomware or corruption replicated to secondary environment | 3 | 5 | 15 | Immutable or otherwise protected backups, separate access, recovery points and restore tests. | Security Lead |
| R08 | Shared SQL dependency and unknown legacy compatibility | 4 | 4 | 16 | Map schemas and SQL features; vendor validation; migrate coupled workloads together or modernize safely. | Application Owner |
| R09 | Single RDS server / insufficient capacity | 3 | 4 | 12 | Assess concurrency; design resilient remote desktop platform and separate production access. | Infrastructure Lead |
| R10 | Unknown peak load and unexplained SAN usage | 4 | 4 | 16 | Collect utilization metrics and reconcile storage before pricing and sizing. | Cloud Engineer |
| R11 | Cloud spend or licensing exceeds budget | 3 | 4 | 12 | Model monthly and one-time costs; review licences; set budgets, tagging and recurring cost reviews. | IT Lead / Finance |
| R12 | IP overlap or incorrect DNS/routing during hybrid migration | 3 | 4 | 12 | Validate IP ranges, routes and DNS; test connectivity in isolated environment before cutover. | Network Lead |
| R13 | Data residency or excessive access | 3 | 5 | 15 | Confirm EU residency per service; least privilege, access review, encryption and auditing. | Security Lead |
| R14 | Migration downtime or failed rollback | 3 | 5 | 15 | Pilot, tested recovery/rollback, approved maintenance windows, staged migration waves. | Migration Lead |

## Key engineering distinctions

- **HA:** reduces downtime when a component fails; two hosts require adequate failover capacity, quorum and a resilient storage design.
- **Disaster recovery:** restores service after major failure; define recovery order, RTO/RPO and failback.
- **Replication:** copies changes and can also propagate corruption; it is not a substitute for backups.
- **Backup:** provides recoverable historical data; test restores and isolate backup access.
- **Infrastructure as Code:** recreates infrastructure configuration, not application data.

## Priority decisions for Phase 2

Resolve R06 (offline production) before selecting the ERP/SQL target, R10 before rightsizing, and R11 before approving the cloud operating model. Establish customer acceptance criteria and risk ownership before implementation.
