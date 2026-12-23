# Resource inventory and creation order

I used 16 resource blocks to describe 37 workload instances. The dependency graph captures two important constraints. The management NIC waits for subnet security, and the Blob role assignment needs both the storage account and the VM identity.

The figures below count managed addresses in the configuration. Actual plan additions depend on the selected state.

![Terraform resource dependencies](../../diagrams/terraform-dependencies.svg)

| Terraform resource type (azurerm prefix omitted) | Local name | Count |
|---|---|---:|
| resource_group | greenfield | 1 |
| virtual_network | greenfield | 1 |
| subnet | tier | 4 |
| network_security_group | tier | 4 |
| subnet_network_security_group_association | tier | 4 |
| network_security_rule | allow | 8 |
| network_security_rule | deny_other | 4 |
| public_ip | management | 1 |
| network_interface | management | 1 |
| linux_virtual_machine | management | 1 |
| storage_account | business | 1 |
| storage_container | business | 3 |
| private_dns_zone | blob | 1 |
| private_dns_zone_virtual_network_link | blob | 1 |
| private_endpoint | blob | 1 |
| role_assignment | management_blob | 1 |
| **Workload total** | | **37** |

Terraform manages the OS disk and identity through the VM. The endpoint includes a DNS zone group and creates its own interface. These are outside the count of independent resource addresses.

The NIC references the management subnet and public IP. Explicit dependencies make it wait for all associations and both sets of security rules. The role assignment needs the VM principal and storage account ID. The DNS link and the endpoint both use the zone, and neither references the other.

The [optional bootstrap](../../bootstrap/remote-state/README.md) adds four independently managed resources in its own state. It reads the current client identity through a data source.
