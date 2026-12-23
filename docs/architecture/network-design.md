# Address planning and network boundaries

I allocated four /24 ranges inside `vnet-greenfield-prod` (10.20.0.0/16). Each tier has a predictable address range that the security rules reference directly from the [Terraform maps](../../infrastructure/locals.tf).

![Network address ranges, interface placement and NSG assignments](../../diagrams/network-topology.svg)

| Subnet suffix | Prefix | Intended role | Defined interfaces |
|---|---|---|---|
| web | 10.20.1.0/24 | Public-facing application entry | None |
| app | 10.20.2.0/24 | Business services | None |
| db | 10.20.3.0/24 | Data services | None |
| mgmt | 10.20.4.0/24 | Administration and private storage | VM NIC and endpoint NIC |

Each range has 251 usable addresses after Azure reservations. Four of 256 possible /24 blocks are allocated. The remaining address space gives the design room to grow, but application throughput depends on the workload.

I kept Azure system routes because the design has no central inspection appliance. [Subnet NSGs](security-design.md) restrict the traffic that routing makes possible. Before peering this network with a corporate environment, I would check for overlapping address ranges.

[Segmentation decision](../decisions/ADR-001-network-segmentation.md) · [Routing decision](../decisions/ADR-007-system-routing.md)
