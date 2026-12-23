# ADR-005: Azure CLI authentication

Accepted for the GreenField lab. See [verification results](../testing/verification-results.md).

## Context
Interactive lab deployment needs simple authentication.

## Decision
Use Azure CLI and ARM_SUBSCRIPTION_ID rather than stored secrets.

## Consequences and alternatives
Not suitable for unattended CI; future OIDC is separate.
