# Architecture overview
One Resource Group in East US 2 contains a VNet, four subnet NSGs, a management VM and private Blob Storage connectivity. The storage service and DNS zone are Azure resources outside the VNet; the endpoint NIC is inside the management subnet.

<!-- ![Overall architecture](../../diagrams/infrastructure-architecture.svg) -->

See [network](network-design.md), [security](security-design.md), [storage](storage-design.md) and [inventory](resource-inventory.md). Web, app and database workloads are reserved, not deployed. Azure system routes are sufficient; no custom route table is needed.
