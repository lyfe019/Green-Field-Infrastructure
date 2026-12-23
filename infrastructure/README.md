# Workload module

Terraform loads these files together. Run the [deployment guide](../docs/deployment/deployment-guide.md) from the repository root.

| Files | Responsibility |
|---|---|
| [versions.tf](versions.tf), [providers.tf](providers.tf), [.terraform.lock.hcl](.terraform.lock.hcl) | Terraform version, AzureRM provider and tested installation checksum selection |
| [main.tf](main.tf), [network.tf](network.tf), [locals.tf](locals.tf) | Resource Group, VNet, address map and inbound rule map |
| [security.tf](security.tf), [compute.tf](compute.tf) | Subnet NSGs, public IP, management NIC and Ubuntu VM |
| [storage.tf](storage.tf) | Private containers, endpoint, DNS and role assignment |
| [variables.tf](variables.tf), [example inputs](terraform.tfvars.example) | Required inputs and optional settings |
| [outputs.tf](outputs.tf) | VM public and private addresses, account name and private endpoint IP |
| [backend.tf](backend.tf) | Local state at first use, optional remote backend for migration |

| Input | Value |
|---|---|
| admin_cidr | Required. Your current trusted public IPv4 /32 |
| storage_account_name | Required. Globally unique, 3–24 lowercase letters or digits |
| ssh_public_key_path | Defaults to ~/.ssh/greenfield_lab.pub |
| vm_size | Defaults to Standard_B1s. Check regional availability |
| storage_public_network_access | Defaults to false. Keep disabled for the private design |

Track the provider lock file. Keep real inputs, state, plan files, credentials and SSH keys outside version control.
