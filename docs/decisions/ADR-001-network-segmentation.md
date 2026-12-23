# ADR-001: Network segmentation

Accepted for the GreenField lab. See [verification results](../testing/verification-results.md).

## Context
Workloads have distinct trust boundaries.

## Decision
Use four /24 subnets within one /16 VNet.

## Consequences and alternatives
More policies to manage than a flat subnet; preserves expansion space.
