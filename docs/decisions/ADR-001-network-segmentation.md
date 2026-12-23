# ADR 001 · Network segmentation

**Decision adopted for GreenField** · [Implementation](../../infrastructure/network.tf) · [Verification T03](../testing/test-plan.md)

## How much isolation does the first release need?

I assigned web, application, database and management traffic to four /24 subnets in one /16 VNet. The same address map drives subnet creation and security rules.

## Alternatives considered

A flat network would leave fewer places to apply policy. Separate VNets would add peering and DNS administration before the teams need independent routing.

## Consequence and review point

Subnet policy depends on correct placement. I would review address overlap and ownership before introducing peering or a second environment.

[All architecture decisions](README.md)
