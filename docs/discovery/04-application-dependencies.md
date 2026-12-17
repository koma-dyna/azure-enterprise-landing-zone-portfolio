# Application Dependency Mapping

**Customer:** AlpenTech Manufacturing GmbH (fictional)  
**Status:** Initial qualitative map; no traffic measurements or dependency discovery have been performed.

## Reported dependencies

| Consumer | Dependency | Purpose | Migration implication |
|---|---|---|---|
| Office employees | RDS-01 | ERP access | Moving RDS changes the user access path and WAN dependency. |
| RDS-01 | ERP-01 | Application access | RDS and ERP must remain reachable with acceptable latency. |
| Production terminals | ERP-01 | Manufacturing transactions | Must remain functional during a WAN outage; exact offline workflow unknown. |
| ERP-01 | SQL-01 | Database operations | Treat as a coupled migration group until compatibility and latency are proven. |
| WEB-01 | SQL-01 | Database operations | Validate database separation, SQL features, authentication and latency. |
| Employees | WEB-01 | Internal web access | Application purpose and required access patterns remain unknown. |
| Employees | FS-01 | File access | Check SMB permissions, local caching and offline access. |
| ERP / RDS / SQL / file services | AD DS / DNS | Identity and name resolution | Keep local identity services where legacy and offline dependencies require them; confirm individual protocols. |

```mermaid
flowchart TD
  U[Office employees] --> RDS[RDS-01]
  U --> WEB[WEB-01]
  U --> FS[FS-01]
  OT[Production terminals] --> ERP[ERP-01]
  RDS --> ERP
  ERP --> SQL[SQL-01]
  WEB --> SQL
  ERP --> AD[AD DS / DNS]
  RDS --> AD
  SQL --> AD
  FS --> AD
```

Arrows indicate dependency (consumer to provider). This is a simplified As-Is map, not an exhaustive network or security diagram.

## Candidate migration groups

| Group | Components | Constraint |
|---|---|---|
| Foundation | Identity, DNS, networking, security, monitoring | Prepare before workload migration. |
| Office services | File services, printing, remote desktop | Separate production-critical use from office-only use. |
| Application group | ERP-01, SQL-01, WEB-01, dependent RDS sessions | Validate shared database and authentication dependencies before splitting or moving. |
| Local production | OT, local DHCP/DNS, offline application/data functions | Must operate independently of Azure connectivity. |

## Validation actions

- Review application configuration, database connections, service accounts and vendor documentation.
- Collect approved network-flow and dependency data across normal and peak workloads.
- Determine whether ERP and WEB use separate databases or shared schemas; verify transaction consistency requirements.
- Confirm printing, file shares, licence servers, scheduled tasks, integrations and monitoring/backup dependencies.
- Identify production functions that can be isolated into a local edge workload, and define offline synchronization and conflict handling if supported.
- Test WAN failure, authentication, latency and application recovery before migrating the coupled application group.

## Cloud-first migration gate

ERP and SQL cannot be moved exclusively to Azure until the offline production requirement is met and demonstrated. Two WAN links reduce outage probability but do not guarantee offline operation. If a supported local edge/offline design is not feasible, retain the affected workloads locally as a documented exception.
