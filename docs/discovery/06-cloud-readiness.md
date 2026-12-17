# Cloud Readiness and Migration Strategy

**Customer:** AlpenTech Manufacturing GmbH (fictional)  
**Status:** Revised Cloud-first proposal; all target services are candidates pending Phase 2 validation.

## Migration strategies

Retain: keep a workload where it is. Rehost: move it with minimal changes. Replatform: change its hosting platform with limited application changes. Refactor: redesign or modify the application. Repurchase: replace it with a different product or SaaS service. Retire: decommission a workload after its function is no longer needed or has been replaced. HA and DR are supporting resilience measures, not migration strategies themselves.

## Workload assessment

| Workload | Initial strategy | Cloud-first target candidate | Conditions / rationale |
|---|---|---|---|
| DC-01 | Retain | Local AD DS / DNS + hybrid identity | Preserve authentication and DNS for offline production. |
| DC-02 | Rehost (conditional) | AD DS on Azure VM, alongside local identity | Verify offline resilience and AD replication; adding a new DC and retiring an old one may be preferable to moving its VM. |
| FS-01 | Replatform | Azure Files + Azure File Sync | Validate SMB/ACL compatibility, storage performance, cost and local availability of all offline-critical data. |
| SQL-01 | Rehost initially; evaluate Replatform later | SQL Server on Azure VM; Azure SQL Managed Instance candidate | ERP vendor support, SQL feature compatibility, performance and offline production are hard gates. Retain until satisfied. |
| ERP-01 | Rehost conditionally; assess Refactor | Windows Server on Azure VM + supported local production edge/offline workflow | No cloud-only deployment until manufacturing continuity is demonstrated. Retain as exception if unsupported. |
| WEB-01 | Replatform if compatible | Azure App Service | Identify runtime, database coupling, authentication and supported network access; otherwise Rehost or Retain. |
| RDS-01 | Replatform conditionally | Azure Virtual Desktop for office users | Check application access, licences, session concurrency and latency. Keep local production access where needed. |
| DHCP-01 | Retain; consider Retire after replacement | Local firewall or supported local DHCP service | Local addressing must not depend on Azure connectivity. |
| MON-01 | Replatform in stages | Azure Monitor for cloud; local monitoring for OT | Verify coverage, log ingestion cost and offline operation; retire PRTG only if replacement coverage is sufficient. |
| PRINT-01 | Repurchase / Retire after replacement (conditional) | Universal Print for compatible office printing | Verify licences, printer compatibility and offline requirements. Retain production printing locally. |

## Proposed cloud platform capabilities

| Capability | Candidate technology |
|---|---|
| Resource governance | Azure subscription/resource organization, RBAC, Azure Policy, tags, budgets |
| Network foundation | Hub-and-spoke VNets, NSGs, routing, private endpoints/DNS where needed |
| Hybrid connectivity | Site-to-site VPN, independent WAN connections |
| Identity | Microsoft Entra ID with existing AD DS; hybrid synchronization to be validated |
| Compute / applications | Azure VM, App Service, Azure Virtual Desktop |
| Data / storage | Azure Files, File Sync, SQL Server on Azure VM; evaluate SQL Managed Instance |
| Business continuity | Azure Backup, compatible replication/DR solution (including Site Recovery where supported) |
| Operations | Azure Monitor plus retained local monitoring |
| Automation | Terraform and Git-based change control |

## Readiness conclusion

The customer is suitable for a staged Cloud-first migration, but readiness is conditional. Existing ERP dependencies, offline manufacturing, unverified licensing, WAN redundancy and incomplete performance data prevent approval of a full migration today. Prioritize cloud foundation and low-risk corporate workloads, and treat production-critical migration as a gated later wave.

The lab will implement a reduced landing zone, not all workload services. The target architecture, service selection, cost estimate and migration-wave plan are Phase 2 deliverables; none are represented as deployed or approved.
