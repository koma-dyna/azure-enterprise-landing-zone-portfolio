# LAB01 — Azure Enterprise Landing Zone

**Project:** AlpenTech Manufacturing GmbH (fictional enterprise case study)  
**Implementation:** Azure training environment  
**Date:** 10 December 2026

## 1. Objective

Design and implement a reusable Azure infrastructure foundation for a cloud-first enterprise. The lab establishes network segmentation, infrastructure as code, centralized state, scoped governance and secure CI automation before application workloads are introduced.

## 2. Architecture

```mermaid
flowchart TD
    Engineer[Engineer / Azure CLI] -->|Local Terraform apply| ARM[Azure Resource Manager]
    Git[GitHub repository] --> CI[Terraform CI]
    Git --> Plan[Terraform Plan / Drift Detection]
    Plan -->|OIDC federation| Entra[Microsoft Entra ID]
    Entra --> MI[Plan managed identity]
    MI -->|Reader| ARM
    MI -->|Blob Data Contributor| State[Azure Blob remote state]
    Engineer --> State
    ARM --> Hub
    subgraph Connectivity[Connectivity resource group]
        Hub[Hub VNet - 10.80.0.0/16]
        Mgmt[Management - 10.80.1.0/24]
        Hub --- Mgmt
    end
    subgraph DEV[Development resource group]
        Dev[DEV VNet - 10.81.0.0/16]
        DA[App - 10.81.1.0/24]
        DD[Data - 10.81.2.0/24]
        Dev --- DA
        Dev --- DD
        DA -->|TCP 1433 permitted by NSG| DD
    end
    subgraph PROD[Production resource group]
        Prod[PROD VNet - 10.82.0.0/16]
        PA[App - 10.82.1.0/24]
        PD[Data - 10.82.2.0/24]
        Prod --- PA
        Prod --- PD
        PA -->|TCP 1433 permitted by NSG| PD
    end
    Hub <-->|VNet peering| Dev
    Hub <-->|VNet peering| Prod
```

The diagram represents the deployed network foundation and management flow, not running application or database workloads. VNet peering is non-transitive; no direct DEV-to-PROD peering is configured.

## 3. Network and security design

| Component | Address space | Purpose |
|---|---|---|
| Hub VNet | `10.80.0.0/16` | Shared connectivity foundation |
| Management subnet | `10.80.1.0/24` | Management network |
| DEV VNet | `10.81.0.0/16` | Development environment |
| DEV application subnet | `10.81.1.0/24` | Application tier |
| DEV data subnet | `10.81.2.0/24` | Data tier |
| PROD VNet | `10.82.0.0/16` | Production-designated lab environment |
| PROD application subnet | `10.82.1.0/24` | Application tier |
| PROD data subnet | `10.82.2.0/24` | Data tier |

Application subnet NSGs permit inbound HTTPS from the management subnet. Data subnet NSGs permit inbound TCP 1433 from the corresponding application subnet. Explicit deny rules block other inbound traffic on those four subnets. Default outbound rules are retained. The management subnet has no dedicated NSG in this implementation.

## 4. Infrastructure as code

- Terraform with the AzureRM provider; exact provider version and Windows/Linux package checksums recorded in the dependency lock file.
- Parameterized network configuration and reusable spoke module for DEV and PROD.
- Resource address migration through `moved` blocks without recreation of existing Azure resources.
- Root outputs expose hub and spoke names and spoke address spaces.
- Remote state stored in a private Azure Blob container, authenticated through Microsoft Entra ID. Blob leases provide state locking. The storage endpoint is network-accessible with authenticated access; anonymous blob access and shared-key authentication are disabled.
- The backend and automation identity were bootstrapped separately from the main Terraform resource lifecycle.

## 5. Governance and access

- Azure Policy assignments at the three lab network resource-group scopes restrict supported regional resources to West Europe and North Europe. This is a regional deployment control, not a comprehensive data-residency guarantee.
- The GitHub planning identity uses OIDC workload identity federation with a trust condition for the repository's main branch.
- The identity has Reader access to the three network resource groups and Storage Blob Data Contributor access to the state container. The latter permits state modifications and requires protection.
- Infrastructure deployment remains an explicitly reviewed local Terraform apply, authenticated through Azure CLI. GitHub has no infrastructure write role in the implemented design.
- Repository workflow uses feature branches, pull requests, CI checks and squash merges.

## 6. Automation

| Workflow | Trigger | Purpose |
|---|---|---|
| `terraform-ci.yml` | Push/PR to main; manual | Formatting, dependency initialization and configuration validation without Azure access |
| `terraform-plan.yml` | Manual, main | Authenticated Terraform plan through OIDC |
| `terraform-drift.yml` | Daily at 06:15 UTC; manual | Detect pending infrastructure changes or execution failures using Terraform exit codes |

The drift workflow flags any nonempty normal plan, which may represent out-of-band changes or unapplied code changes. It never applies changes automatically. Scheduled execution is configured in the merged workflow.

## 7. Implementation evidence

- Network refactoring completed with zero Azure resource additions, changes or deletions; all 23 network resource state addresses remained present.
- Remote state migration completed successfully, with the state blob present in Azure and state locking visible in Terraform output.
- GitHub CI passed after cross-platform provider checksums were added.
- Authenticated GitHub Terraform Plan completed successfully (run `48565252919`; subsequent run `48566820573` also succeeded).
- Network outputs were applied successfully without Azure resource changes.
- Pull request #1 (network outputs) and #2 (scheduled drift detection) were merged after successful CI checks.
- Final recorded main-branch commit: `6433ee4`.

## 8. Operational handover

From the repository root, an authorized engineer can initialize and inspect the infrastructure:

```powershell
az login
$env:ARM_SUBSCRIPTION_ID = (az account show --query id -o tsv)
terraform -chdir=terraform init
terraform -chdir=terraform plan
terraform -chdir=terraform output
```

Verify the active subscription before any operation. Review a saved plan before applying it. Keep state files, backups, saved plans, credentials and corporate identifiers out of public portfolio material. Monitor Azure spending and GitHub workflow usage while the lab remains active. Storage and retained blob data can incur ongoing charges.

## 9. Next project

LAB02 — Secure Three-Tier Cloud Application: extend the landing zone with an application workload, data services, controlled connectivity and deployment automation. Service-specific networking and cost controls will be designed before deployment.
