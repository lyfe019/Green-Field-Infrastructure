# ADR-001: Network segmentation

Status: selected design; live verification pending.

## Context
Workloads have distinct trust boundaries.

## Decision
Use four /24 subnets within one /16 VNet.

## Consequences and alternatives
More policies to manage than a flat subnet; preserves expansion space.
