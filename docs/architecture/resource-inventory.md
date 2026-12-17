# Resource inventory
| Resource | Count |
|---|---:|
| Resource Group | 1 |
| VNet / subnets | 1 / 4 |
| NSGs / associations | 4 / 4 |
| Explicit NSG rules | 12 |
| Public IP / NIC / VM | 1 each |
| OS disk / VM identity | 1 each, implicit |
| Storage account / containers | 1 / 3 |
| Private endpoint / DNS zone / VNet link | 1 each |
| DNS zone group / endpoint NIC | implicit |
| Blob role assignment | 1 |
Separate optional state bootstrap creates its own Resource Group, account, container and role assignment. Counts are design targets, not deployment evidence.
<!-- ![Dependencies](../../diagrams/terraform-dependencies.svg) -->
