# ADR 005 · Operator authentication

**Decision adopted for GreenField** · [Implementation](../../infrastructure/providers.tf) · [Verification T01–T02](../testing/test-plan.md)

## How should interactive changes and automated checks authenticate?

I use an Azure CLI session and an explicit subscription ID for interactive work. The GitHub Actions workflow checks configuration without a deployment identity.

## Alternatives considered

A stored client secret would add rotation and distribution responsibilities. The current workflow has no reason to authenticate for an apply.

## Consequence and review point

Unattended changes would require a separate design. I would use workload identity federation, constrained roles and an approval boundary for deployment.

[All architecture decisions](README.md)
