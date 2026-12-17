# ADR-002: Subnet-level NSGs

Status: selected design; live verification pending.

## Context
Default VNet routing permits reachability.

## Decision
Use one NSG per subnet with explicit inbound allow and deny rules.

## Consequences and alternatives
More rules than a shared NSG; clearer tier-specific policy.
