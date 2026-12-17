# Infrastructure Inventory (As-Is)

**Customer:** AlpenTech Manufacturing GmbH (fictional)  
**Status:** Simulated discovery baseline; incomplete items require validation.

## Physical infrastructure

| Component | Quantity | Details |
|---|---:|---|
| VMware ESXi hosts | 3 | Dell PowerEdge R740; 32 physical cores and 256 GB RAM per host; seven years old |
| Shared SAN | 1 | 12 TB SSD; 7.8 TB reported used |
| FortiGate firewall | 2 | HQ: 100F; Vienna: 60F; FortiGuard active for another 18 months |
| Managed switches | 6 | Models, firmware and redundancy unknown |
| Physical backup server | 1 | Veeam Backup & Replication |
| Workstations | 150 | OS, configuration and management details not yet confirmed |

Server hardware support ends in six months. SAN controller, fabric, power and disk redundancy are not confirmed.

## Virtual server inventory

| Host | Role | vCPU | RAM (GB) | Provisioned disk (GB) | Mean CPU | RAM used (GB) | Used disk (GB) |
|---|---|---:|---:|---:|---:|---:|---:|
| DC-01 | AD DS / DNS | 2 | 4 | 80 | 8% | 2.8 | 35 |
| DC-02 | AD DS / DNS | 2 | 4 | 80 | 5% | 2.5 | 32 |
| FS-01 | File server | 4 | 16 | 2000 | 15% | 10 | 1600 |
| SQL-01 | Microsoft SQL Server | 8 | 32 | 500 | 45% | 26 | 380 |
| ERP-01 | ERP application | 8 | 32 | 200 | 35% | 21 | 120 |
| WEB-01 | Internal web application | 4 | 8 | 100 | 12% | 3 | 40 |
| RDS-01 | Remote Desktop Services | 8 | 32 | 150 | 55% | 24 | 95 |
| DHCP-01 | DHCP | 2 | 4 | 60 | 2% | 1 | 20 |
| MON-01 | Monitoring | 4 | 8 | 100 | 20% | 5 | 65 |
| PRINT-01 | Print server | 2 | 4 | 60 | 3% | 1 | 15 |
| **Total** | **10 VMs** | **44** | **144** | **3330** | — | **96.3** | **2402** |

Disk quantities use decimal GB/TB for this case study. The SAN reports 7.8 TB used, significantly more than the listed guest data (2.402 TB). Reconcile snapshots, other datastores, backup files, unlisted workloads and allocation accounting before sizing or migration. No explanation has yet been confirmed. Mean utilization alone is insufficient for rightsizing; obtain peak and percentile CPU/RAM, disk IOPS/throughput and network measurements across representative business cycles.

## Network inventory

| VLAN | CIDR | Function |
|---:|---|---|
| 10 | 192.168.10.0/24 | Management |
| 20 | 192.168.20.0/24 | Servers |
| 30 | 192.168.30.0/24 | Clients |
| 40 | 192.168.40.0/24 | Production / OT |
| 50 | 192.168.50.0/24 | Guest |
| 60 | 192.168.60.0/24 | Backup |
| 70 | 192.168.70.0/24 | Vienna branch |

| Link | Bandwidth | Redundancy |
|---|---|---|
| Dornbirn internet | 500/500 Mbit/s | None reported |
| Vienna internet | 250/100 Mbit/s | None reported |
| Inter-site | FortiGate IPsec VPN | Secondary path not reported |

```mermaid
flowchart TD
  NET[Internet] --> HQ[FortiGate HQ]
  NET --> BR[FortiGate Vienna]
  HQ ---|IPsec VPN| BR
  HQ --> LAN[HQ LAN / VLANs]
  BR --> BLAN[Branch LAN]
  LAN --> ESX[3 ESXi hosts]
  ESX --> SAN[Shared SAN]
  LAN --> BKP[Physical Veeam server]
  LAN --> OT[Production / OT]
```

## Existing software and services

| Function | Current technology |
|---|---|
| Identity | Active Directory; Microsoft 365 / Entra ID relationship to be verified |
| Email | Exchange Online |
| Productivity | Microsoft 365 |
| Endpoint security | Microsoft Defender (plan and coverage unknown) |
| Backup | Veeam Backup & Replication |
| Monitoring | PRTG |
| Site connectivity | FortiGate IPsec |

## Discovery evidence still required

- OS, hypervisor, database and application versions, editions, support and licences.
- Actual performance metrics, data growth, backup sizes and retention.
- Firewall rules, IP routing, DNS, inter-VLAN flows, ISP diversity and latency.
- VMware HA configuration, SAN redundancy and restore-test evidence.
- Identity synchronization, permissions, service accounts and application ownership.

In a real engagement, export inventory from vCenter, review PRTG and Veeam reports, and use an approved discovery tool such as Azure Migrate where supported. No discovery appliance or scan was actually deployed for this fictional scenario.
