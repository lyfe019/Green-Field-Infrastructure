# ADR-004: Terraform state

Accepted for the GreenField lab. See [verification results](../testing/verification-results.md).

## Context
Local state is unsuitable for team collaboration.

## Decision
Bootstrap a separate Azure Blob backend and migrate after verification.

## Consequences and alternatives
Backend needs separate lifecycle and access management.
