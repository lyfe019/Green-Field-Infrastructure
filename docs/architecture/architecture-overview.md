# Architecture overview

I split the design into a network for future workloads, an administrative entry point and an independently managed storage service. The workload resource group is `rg-greenfield-prod` in East US 2. The production tag describes the simulated environment.

![GreenField resource boundaries and access paths](../../diagrams/infrastructure-architecture.svg)

## Two paths through the design

**Administrative access.** A trusted workstation reaches a static public IP attached to the management NIC. The subnet NSG checks the source /32. Ubuntu requires an SSH key. Those checks protect different parts of the connection.

**Business file access.** The VM resolves the Blob hostname to a private address in its own subnet. Azure Private Link carries the request to the storage service. The account role determines what the VM identity may do. Storage and the DNS zone sit outside the VNet.

## Scope and resilience

The web, application and database tiers have subnet definitions and rules. They contain no application hosts. The single VM, one region and locally redundant storage leave availability and regional recovery as separate design decisions. I would establish recovery objectives and assess data residency before choosing a production region for a Lagos business.

[Network](network-design.md) · [Security](security-design.md) · [Storage](storage-design.md) · [Inventory](resource-inventory.md)
