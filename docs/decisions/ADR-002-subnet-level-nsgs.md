# ADR 002 · Subnet security groups

**Decision adopted for GreenField** · [Implementation](../../infrastructure/security.tf) · [Verification T04 and T11](../testing/test-plan.md)

## Where should the default inbound decision live?

I attached one NSG to each subnet and applied an explicit priority-4000 deny after the permitted TCP flows. This gives a newly attached host the policy of its tier.

## Alternatives considered

A single shared NSG would tie every change to the same rule set. Per-NIC policy would multiply the number of associations as hosts are added.

## Consequence and review point

A tier-wide permission extends to all matching hosts. I would narrow membership or introduce workload-specific controls where services in the same tier have different trust requirements.

[All architecture decisions](README.md)
