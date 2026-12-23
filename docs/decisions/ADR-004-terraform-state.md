# ADR 004 · Terraform state ownership

**Decision adopted for GreenField** · [Implementation](../../infrastructure/backend.tf) · [Verification T09–T10](../testing/test-plan.md)

## What happens to state when the workload is removed?

I isolated the optional backend in its own Terraform root. The workload starts with local state and can migrate to a dedicated Blob container. The bootstrap has its own state.

## Alternatives considered

A local file is practical for one operator but complicates shared access. Placing the backend inside the workload would couple its lifecycle to teardown.

## Consequence and review point

The backend requires its own backup and access review. I would require shared state before concurrent operators manage the same environment.

[All architecture decisions](README.md)
