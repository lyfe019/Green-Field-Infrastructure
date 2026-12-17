# Network design
VNet: `vnet-greenfield-prod`, 10.20.0.0/16.
| Subnet | CIDR | Role |
|---|---|---|
| web | 10.20.1.0/24 | Future web workloads |
| app | 10.20.2.0/24 | Future application services |
| db | 10.20.3.0/24 | Future database |
| mgmt | 10.20.4.0/24 | VM and private endpoint |
Each /24 has 251 usable addresses after Azure reservations. Routing provides reachability; NSGs enforce permission.
<!-- ![Network topology](../../diagrams/network-topology.svg) -->
