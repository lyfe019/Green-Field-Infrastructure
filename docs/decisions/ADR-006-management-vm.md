# ADR 006 · Management VM

**Decision adopted for GreenField** · [Implementation](../../infrastructure/compute.tf) · [Verification T05–T07](../testing/test-plan.md)

## How can an operator test private DNS and Blob access from inside the network?

I specified one Ubuntu 22.04 VM with a static public IP, a single trusted source /32 and SSH key authentication. Its managed identity provides an internal test client.

## Alternatives considered

Bastion or VPN would remove direct public SSH exposure. For this single-host design, I chose the smaller footprint and accepted an IP allowlist that must track source changes.

## Consequence and review point

A public address remains attached. I would move administrative access behind private connectivity before onboarding multiple operators or sensitive workloads.

[All architecture decisions](README.md)
