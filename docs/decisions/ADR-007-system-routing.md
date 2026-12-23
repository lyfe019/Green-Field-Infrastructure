# ADR 007 · Azure system routing

**Decision adopted for GreenField** · [Implementation](../../infrastructure/network.tf) · [Verification T03, T04 and T11](../testing/test-plan.md)

## Does traffic between these four subnets need custom routes?

I relied on Azure system routes inside the VNet. Subnet NSGs apply the permitted flows independently of route selection.

## Alternatives considered

A custom route table would introduce additional paths to maintain without an inspection device or a required next hop.

## Consequence and review point

The network lacks centralized inspection. A future firewall, hybrid connection or mandated outbound route would justify revisiting this decision and testing return paths.

[All architecture decisions](README.md)
