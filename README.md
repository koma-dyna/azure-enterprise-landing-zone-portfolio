# Azure Enterprise Landing Zone

**LAB01 Â· Cloud & DevOps Engineering Portfolio**

A Terraform-managed Azure infrastructure foundation based on a fictional manufacturing enterprise moving towards a cloud-first operating model. The project combines network architecture, infrastructure as code, cloud governance and passwordless automation in a cost-conscious training environment.

## Project objectives

- Establish a reusable cloud foundation for future application workloads.
- Separate development and production networks using hub-and-spoke architecture.
- Manage infrastructure consistently through version-controlled Terraform configuration.
- Restrict cloud operations through Azure Policy and scoped role assignments.
- Automate code validation, infrastructure planning and configuration consistency checks using GitHub Actions.

## Architecture

```mermaid
flowchart TB
    Engineer[Engineer / Azure CLI] -->|Reviewed local apply| ARM[Azure Resource Manager]
    Repo[GitHub repository] --> CI[Terraform CI]
    Repo --> Plan[Terraform Plan / Drift Detection]
    Plan -->|OIDC token exchange| Entra[Microsoft Entra ID]
    Entra --> Identity[Plan managed identity]
    Identity -->|Reader| ARM
    Identity -->|Blob Data Contributor| State[Azure Blob remote state]
    Engineer --> State
    ARM --> Hub
    subgraph Connectivity[Connectivity]
        Hub[Hub VNet - 10.80.0.0/16]
        Mgmt[Management - 10.80.1.0/24]
        Hub --- Mgmt
    end
    subgraph Dev[Development]
        DV[DEV VNet - 10.81.0.0/16]
        DA[App - 10.81.1.0/24]
        DD[Data - 10.81.2.0/24]
        DV --- DA
        DV --- DD
        DA -->|NSG allows TCP 1433| DD
    end
    subgraph Prod[Production]
        PV[PROD VNet - 10.82.0.0/16]
        PA[App - 10.82.1.0/24]
        PD[Data - 10.82.2.0/24]
        PV --- PA
        PV --- PD
        PA -->|NSG allows TCP 1433| PD
    end
    Hub <-->|VNet peering| DV
    Hub <-->|VNet peering| PV
```

### Network design

| Network | Address space | Subnets |
| --- | --- | --- |
| Hub | `10.80.0.0/16` | Management: `10.80.1.0/24` |
| DEV | `10.81.0.0/16` | App: `10.81.1.0/24`, Data: `10.81.2.0/24` |
| PROD | `10.82.0.0/16` | App: `10.82.1.0/24`, Data: `10.82.2.0/24` |

Each spoke is peered with the hub. NSGs on the application and data subnets allow selected inbound flows (management-to-app HTTPS and same-spoke app-to-data SQL) and deny other inbound traffic. These rules describe the intended network access for future workloads; the landing zone itself does not host application servers or databases.

### Governance and identity

- Azure Policy restricts supported regional resource deployments to West Europe and North Europe within the three Terraform-managed resource groups.
- A user-assigned managed identity authenticates GitHub Actions through Microsoft Entra workload identity federation (OIDC), without a long-lived Azure client secret.
- The plan identity has Reader access to the three infrastructure resource groups and Storage Blob Data Contributor access to the remote state container. The latter is a write-capable permission used for backend operations and locking.
- Terraform state is stored in Azure Blob Storage, using Entra authentication and state locking. The backend and automation identity are bootstrapped separately from the workload infrastructure.
- Infrastructure deployment is performed locally after plan review, with the engineer's authorized Azure session.

## Technology stack

| Area | Technologies |
| --- | --- |
| Cloud | Azure Virtual Network, VNet Peering, NSG, Blob Storage |
| Infrastructure as Code | Terraform, AzureRM provider, HCL, reusable modules, moved blocks |
| Identity and security | Microsoft Entra ID, Managed Identity, OIDC, Azure RBAC, Azure Policy |
| DevOps | Git, GitHub, GitHub Actions, pull requests, Bash, PowerShell |

## Repository structure

```text
.
â”œâ”€â”€ examples/workflows/
â”‚   â”œâ”€â”€ terraform-ci.yml
â”‚   â”œâ”€â”€ terraform-plan.yml
â”‚   â””â”€â”€ terraform-drift.yml
â”œâ”€â”€ docs/
â”‚   â””â”€â”€ LAB01-Handover.md
â””â”€â”€ terraform/
    â”œâ”€â”€ modules/spoke/
    â”‚   â”œâ”€â”€ main.tf
    â”‚   â”œâ”€â”€ variables.tf
    â”‚   â””â”€â”€ outputs.tf
    â”œâ”€â”€ backend.tf
    â”œâ”€â”€ governance.tf
    â”œâ”€â”€ main.tf
    â”œâ”€â”€ moved.tf
    â”œâ”€â”€ outputs.tf
    â”œâ”€â”€ peering.tf
    â”œâ”€â”€ providers.tf
    â”œâ”€â”€ security.tf
    â”œâ”€â”€ spokes.tf
    â”œâ”€â”€ variables.tf
    â””â”€â”€ .terraform.lock.hcl
```

## Automation workflows

| Workflow | Trigger | Purpose |
| --- | --- | --- |
| Terraform CI | Push to main, pull request, manual | Formatting, dependency initialization and configuration validation without Azure credentials |
| Terraform Plan | Manual, main | Authenticated plan against Azure and remote state |
| Terraform Drift Detection | Daily at 06:15 UTC, manual | Scheduled plan; reports proposed changes or execution failures |

Changes follow a feature branch â†’ pull request â†’ CI â†’ merge â†’ plan review â†’ authorized local apply process. Scheduled checks do not automatically remediate infrastructure. A non-empty plan can indicate drift or intended changes that have not yet been applied.

## Working with the lab

Prerequisites: Git, Azure CLI, Terraform 1.17.3 (matching the lab CI), an authorized Azure subscription, and access to the existing backend. The AzureRM version is pinned in the committed dependency lock file. For a separate deployment, bootstrap your own storage backend and configure its settings, identity, federation and scoped RBAC before initialization. Obtain approval before operating in a shared or corporate subscription.

From the repository root in PowerShell:

```powershell
az login
az account show --output table
# Confirm the active account and subscription before proceeding.
$env:ARM_SUBSCRIPTION_ID = (az account show --query id -o tsv)

cd terraform
terraform init -lockfile=readonly
terraform fmt -check -recursive
terraform validate
terraform plan -out=tfplan
# Review the complete plan before any authorized deployment.
terraform apply tfplan
terraform output
```

The GitHub OIDC workflows require repository variables `AZURE_CLIENT_ID`, `AZURE_TENANT_ID` and `AZURE_SUBSCRIPTION_ID` and matching federated identity settings for the repository's main branch. Azure permissions are granted separately through RBAC.

Do not commit state files, state backups, saved plans, credentials or provider caches. Do commit `.terraform.lock.hcl`. Treat remote state and plan logs as sensitive operational data.

## Implementation results

- Hub-and-spoke network provisioned with reusable DEV and PROD configuration.
- Existing spoke resources migrated into a module using `moved` blocks without recreation.
- Local state migrated to Azure Blob Storage; remote state access and locking verified.
- Terraform CI successfully executed on a Linux GitHub runner using cross-platform provider checksums.
- Azure OIDC authentication and remote Terraform Plan successfully executed in GitHub Actions.
- Feature branch and pull request workflows exercised successfully.
- Scheduled infrastructure consistency workflow configured.

## Documentation

See [LAB01 technical handover](docs/LAB01-Handover.md) for additional architecture and implementation details.

This is a training implementation of a landing-zone foundation, not a production enterprise migration. Future labs build on this architecture with application workloads, private service connectivity, monitoring and additional operational controls.


## Portfolio Edition

This repository is a public portfolio snapshot.

Azure deployment workflows are provided as inactive examples
under examples/workflows.

Before deploying, configure your own Azure subscription,
remote state storage, identities and environment variables.
Replace REPLACE_WITH_STORAGE_ACCOUNT in backend.tf.

