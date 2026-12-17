# GreenField Agriculture Technologies — Azure Cloud Infrastructure

**Status: implementation in progress | Azure | Terraform | East US 2**

A portfolio engineering simulation for a Lagos agricultural technology company with 45 employees and approximately 2,000 customers. The goal is a secure, repeatable cloud foundation supporting future expansion across West Africa.

## Business problem
Manual server provisioning, weak network separation, database exposure risk, growing demand and fragmented file storage motivate the design. This project provisions the foundation, not the agricultural application.

## Architecture
<!-- Replace the following link with an embedded image when the final diagram is available:
![GreenField architecture](diagrams/infrastructure-architecture.svg)
-->
[Architecture diagram plan](diagrams/README.md) · [Detailed design](docs/architecture/architecture-overview.md)

```mermaid
flowchart LR
  Admin -->|Restricted SSH| VM[Management VM]
  VM --> PE[Blob private endpoint]
  PE --> Blob[Blob Storage]
  VM -. DNS .-> DNS[Private DNS zone]
  Web[Reserved web subnet] -. 8080 .-> App[Reserved app subnet]
  App -. 5432 .-> DB[Reserved database subnet]
```

| Component | Configuration |
|---|---|
| VNet | 10.20.0.0/16 |
| Web / App / DB / Management | 10.20.1.0/24 through 10.20.4.0/24 |
| Security | Four subnet NSGs, restricted SSH |
| Compute | Ubuntu management VM, system-assigned identity |
| Storage | Three private containers, private endpoint, private DNS |

## Quick start
Read [prerequisites](docs/deployment/prerequisites.md) and [deployment guide](docs/deployment/deployment-guide.md) before running commands. Azure resources incur charges.

```bash
az login
az account set --subscription YOUR_SUBSCRIPTION_ID
export ARM_SUBSCRIPTION_ID="$(az account show --query id -o tsv)"
cd infrastructure
cp terraform.tfvars.example terraform.tfvars
# Edit variables and generate SSH key before planning.
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=greenfield.tfplan
```
Review the plan before applying. See the teardown guide when finished.

## Documentation
| Area | Entry point |
|---|---|
| Business | [Company](docs/business/company-overview.md), [Problems](docs/business/business-problems.md), [Requirements](docs/business/requirements.md) |
| Architecture | [Overview](docs/architecture/architecture-overview.md), [Network](docs/architecture/network-design.md), [Security](docs/architecture/security-design.md), [Storage](docs/architecture/storage-design.md), [Inventory](docs/architecture/resource-inventory.md) |
| Decisions | [ADR index](docs/decisions/README.md) |
| Deployment | [Authentication](docs/deployment/azure-authentication.md), [Deployment](docs/deployment/deployment-guide.md), [Teardown](docs/deployment/teardown-guide.md) |
| Verification | [Test plan](docs/testing/test-plan.md), [Results](docs/testing/verification-results.md), [Evidence](evidence/README.md) |
| Operations | [State](docs/operations/state-management.md), [Troubleshooting](docs/operations/troubleshooting.md), [Costs](docs/operations/cost-management.md) |
| Handbook | [Handbook index](handbook/README.md) |

## Evidence and limitations
The original exercise recorded a successful Resource Group apply. Remaining infrastructure is proposed and requires live validation. No application/database workloads, production HA, comprehensive egress controls or disaster recovery are implemented. CI validates configuration only, not deployment. Do not publish state, plans, keys or personal identifiers.

## Author
Giovanni Amanam Udoaka — [Engineering portfolio](https://solutionworld.site.je/).
