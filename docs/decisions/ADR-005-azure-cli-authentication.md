# ADR-005: Azure CLI authentication

Status: selected design; live verification pending.

## Context
Interactive lab deployment needs simple authentication.

## Decision
Use Azure CLI and ARM_SUBSCRIPTION_ID rather than stored secrets.

## Consequences and alternatives
Not suitable for unattended CI; future OIDC is separate.
