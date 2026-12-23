# GreenField Agriculture Technologies · Azure infrastructure

**Terraform 1.9+ · AzureRM 4.81.0 · East US 2**  
[Five architecture drawings](diagrams/README.md) · [Practical handbook](handbook/GreenField-Terraform-Handbook.pdf) · [Verification results](docs/testing/verification-results.md)

GreenField is a simulated agricultural technology company in Lagos with 45 employees and about 2,000 customers. Farmers, distributors and retailers need a common place to manage records as the business expands across West Africa.

Manual server setup left GreenField with inconsistent network access and files tied to individual machines. This project defines a repeatable Azure foundation with separate network policies for each tier and private access to shared business files.

## Architecture

![A trusted administrator connects to a management VM. A private endpoint links the VM to Blob Storage. The three workload subnets are reserved.](diagrams/infrastructure-architecture.svg)

- **Administration.** One public IPv4 address specified as a /32 can initiate SSH to the Ubuntu VM. The VM accepts a key and uses a system-assigned identity for Azure access.
- **Network.** Four /24 subnets share one /16 VNet. Eight TCP allow rules and four catch-all inbound denies govern the subnet hosts. The web, application and database subnets contain no servers.
- **Storage.** A private DNS zone resolves the Blob hostname to the endpoint in the management subnet. Three containers hold product images, business documents and delivery records. Public network access defaults to off.
- **State.** The workload root starts with local state. An independent bootstrap can create the backend for a subsequent migration.

## What has been checked

The original exercise recorded a Resource Group apply. The revised repository passed formatting and six offline Terraform tests on the input variables and network rules. The [verification register](docs/testing/verification-results.md) distinguishes these checks from provider validation and live deployment. No Azure resources were changed during this revision.

## Start here

Read the [deployment guide](docs/deployment/deployment-guide.md) **before initializing an existing deployment**. Reuse the state that owns the Resource Group. A new state with the same resource names can cause conflicts.

For local checks, install Terraform and run these commands from the repository root in Bash.

```bash
terraform fmt -check -recursive
bash scripts/test-offline.sh
```

The tests run in a temporary directory without Azure credentials. For the full configuration, see [prerequisites](docs/deployment/prerequisites.md) and [Azure CLI sign-in](docs/deployment/azure-authentication.md). Review all planned actions and costs before deploying.

## Project guide

| Question | Where to look |
|---|---|
| What does GreenField need? | [Company](docs/business/company-overview.md) · [Business problems](docs/business/business-problems.md) · [Requirements](docs/business/requirements.md) |
| What does the design include? | [Overview](docs/architecture/architecture-overview.md) · [Network](docs/architecture/network-design.md) · [Security](docs/architecture/security-design.md) · [Storage](docs/architecture/storage-design.md) · [Inventory](docs/architecture/resource-inventory.md) |
| Why these choices? | [Seven architecture decisions](docs/decisions/README.md) |
| How do I deploy it? | [Terraform root](infrastructure/README.md) · [Deployment](docs/deployment/deployment-guide.md) · [Remote state](docs/operations/state-management.md) |
| How do I verify it? | [Test plan](docs/testing/test-plan.md) · [Results](docs/testing/verification-results.md) · [Evidence](evidence/README.md) |
| How do I operate or remove it? | [Costs](docs/operations/cost-management.md) · [Troubleshooting](docs/operations/troubleshooting.md) · [Teardown](docs/deployment/teardown-guide.md) |

The application, database engine, high availability, disaster recovery and comprehensive egress controls are outside this lab. The `production` tag identifies the simulated environment.

**Giovanni Amanam Udoaka** · [Engineering portfolio](https://solutionworld.site.je/)
