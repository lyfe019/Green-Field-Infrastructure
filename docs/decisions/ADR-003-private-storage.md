# ADR 003 · Private business storage

**Decision adopted for GreenField** · [Implementation](../../infrastructure/storage.tf) · [Verification T06–T08](../testing/test-plan.md)

## How can a replacement VM reach business records securely?

I chose a Blob private endpoint, linked private DNS and a system-assigned VM identity. I disabled public network access by default and disabled shared keys.

## Alternatives considered

Public endpoint restrictions could reduce the number of networking resources. Private Link gives the client an internal destination and keeps the usual service hostname.

## Consequence and review point

The endpoint adds cost and a DNS dependency. Account-wide access is broader than a future application needs. I would assign separate identities and container scopes as services arrive.

[All architecture decisions](README.md)
