# ADR-007: System routing

Status: selected design; live verification pending.

## Context
All tiers are within one VNet.

## Decision
Use Azure system routes rather than custom route tables.

## Consequences and alternatives
No forced firewall inspection; revisit if requirements change.
