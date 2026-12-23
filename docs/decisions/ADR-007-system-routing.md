# ADR-007: System routing

Accepted for the GreenField lab. See [verification results](../testing/verification-results.md).

## Context
All tiers are within one VNet.

## Decision
Use Azure system routes rather than custom route tables.

## Consequences and alternatives
No forced firewall inspection; revisit if requirements change.
