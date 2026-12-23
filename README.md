# GreenField | Azure infrastructure with Terraform

**Giovanni Amanam Udoaka** · Cloud Infrastructure Engineer · Independent case study

[Engineering case study (PDF)](handbook/GreenField-Azure-Infrastructure-Case-Study.pdf) · [Architecture drawings](diagrams/README.md) · [Terraform implementation](infrastructure/README.md) · [Test evidence](evidence/README.md)

GreenField is a simulated agricultural supply chain company in Lagos. Its business records were tied to individual servers, and a flat network left the database exposed to more systems than necessary. I designed an Azure foundation around two requirements. Replacing a server should leave business files intact, and a web server should have no direct database connection.

I wrote the Terraform for the network, management host and storage account, defined the access rules, and built six offline tests. I also separated state storage from the infrastructure it manages.

![GreenField architecture showing the management VM, private Blob endpoint, DNS zone and reserved workload subnets](diagrams/infrastructure-architecture.svg)

## Engineering decisions

| Constraint | My implementation | Trade-off |
|---|---|---|
| Only the application tier needs database access on TCP 5432 | [Subnet security groups](docs/architecture/security-design.md) allow the application subnet and deny unmatched inbound traffic | Subnet membership becomes a trust boundary. Future hosts need placement review. |
| Business files must survive VM replacement | [Three private Blob containers](docs/architecture/storage-design.md) use a private endpoint, linked DNS and a VM identity | The identity can modify all three containers. Separate workload identities would narrow that scope. |
| Administration needs a reachable diagnostic host | [One Ubuntu VM](docs/decisions/ADR-006-management-vm.md) accepts key-based SSH from one trusted IPv4 address | The public IP remains exposed to the permitted source. A private access service is the next hardening step. |
| Workload teardown must preserve remote state | [A separate Terraform root](bootstrap/remote-state/README.md) owns the optional backend | Its state needs independent custody and recovery procedures. |

## Implementation and verification

The [configuration](docs/architecture/resource-inventory.md) defines **37 managed instances** in East US 2 and four more in the optional backend. Web, application and database subnets reserve space for future services. The only VM defined is the management host.

**Six offline tests passed.** They check the address plan, the eight inbound allows, changes to the trusted administrator address, private storage defaults and invalid inputs. [Test definitions](tests/offline/network.tftest.hcl) · [Execution log](evidence/local/2026-12-23-offline.txt)

The original deployment record covers the resource group alone. Both Terraform roots initialized with AzureRM 4.81.0. The local runtime blocked the provider socket during validation, so full provider validation and live traffic checks remain unverified. [Verification report](docs/testing/verification-results.md)

## Technical review

- [Business requirements](docs/business/requirements.md) connect each design objective to a verification method.
- [Seven architecture decisions](docs/decisions/README.md) explain the options I considered and when I would revisit them.
- [GitHub Actions](.github/workflows/terraform-validation.yml) separates configuration checks from deployment. The workflow has no apply stage.
- [Operations](docs/deployment/deployment-guide.md) covers state ownership, rollout and [cost controls](docs/operations/cost-management.md).

**Stack** · Microsoft Azure, Terraform, AzureRM, Azure CLI, Ubuntu, Bash, GitHub Actions

[Giovanni Amanam Udoaka · Engineering portfolio](https://solutionworld.site.je/)
