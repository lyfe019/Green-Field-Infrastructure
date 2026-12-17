# ADR-006: Management VM

Status: selected design; live verification pending.

## Context
Private service diagnostics require an internal client.

## Decision
Use a small Ubuntu VM with restricted public SSH.

## Consequences and alternatives
Cheaper than dedicated Bastion in this lab but public IP exposure remains.
