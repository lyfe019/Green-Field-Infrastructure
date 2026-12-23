# ADR-006: Management VM

Accepted for the GreenField lab. See [verification results](../testing/verification-results.md).

## Context
Private service diagnostics require an internal client.

## Decision
Use a small Ubuntu VM with restricted public SSH.

## Consequences and alternatives
Cheaper than dedicated Bastion in this lab but public IP exposure remains.
