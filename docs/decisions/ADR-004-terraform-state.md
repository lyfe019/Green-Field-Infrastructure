# ADR-004: Terraform state

Status: selected design; live verification pending.

## Context
Local state is unsuitable for team collaboration.

## Decision
Bootstrap a separate Azure Blob backend and migrate after verification.

## Consequences and alternatives
Backend needs separate lifecycle and access management.
