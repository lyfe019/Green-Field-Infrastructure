# GreenField | Workload implementation

I organized the workload as one Terraform root with 16 resource blocks. Maps expand the repeated subnets and security rules, bringing the [inventory](../docs/architecture/resource-inventory.md) to 37 managed instances. This layout keeps relationships visible without a module boundary for every resource type.

The most useful review path starts in [locals.tf](locals.tf). The same subnet map defines both the network ranges and the trusted source prefixes in the inbound rules. The [offline tests](../tests/offline/network.tftest.hcl) check the resulting policy.

## Code ownership

| Files | Responsibility |
|---|---|
| [versions.tf](versions.tf), [providers.tf](providers.tf), [.terraform.lock.hcl](.terraform.lock.hcl) | Terraform version, AzureRM provider and provider checksums |
| [main.tf](main.tf), [network.tf](network.tf), [locals.tf](locals.tf) | Resource Group, VNet, address map and inbound rule map |
| [security.tf](security.tf), [compute.tf](compute.tf) | Subnet NSGs, public IP, management NIC and Ubuntu VM |
| [storage.tf](storage.tf) | Private containers, endpoint, DNS and role assignment |
| [variables.tf](variables.tf), [example inputs](terraform.tfvars.example) | Required inputs and optional settings |
| [outputs.tf](outputs.tf) | VM public and private addresses, account name and private endpoint IP |
| [backend.tf](backend.tf) | Local state at first use, optional remote backend for migration |

## Configuration contract

| Input | Value |
|---|---|
| admin_cidr | Required. Your current trusted public IPv4 /32 |
| storage_account_name | Required. Globally unique, 3–24 lowercase letters or digits |
| ssh_public_key_path | Defaults to ~/.ssh/greenfield_lab.pub |
| vm_size | Defaults to Standard_B1s. Check regional availability |
| storage_public_network_access | Defaults to false. Keep disabled for the private design |

The provider lock file belongs in Git. Environment inputs, state, plans and credentials stay private. [Release controls](../docs/deployment/deployment-guide.md)
