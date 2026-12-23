# Failure analysis

## Observed issue · AzureRM schema loading

Both roots installed the signed AzureRM provider. Validation then failed when the runtime refused the provider’s local Unix socket. The [diagnostic log](../../evidence/local/2026-12-23-provider.txt) identifies this boundary before any live Azure check.

I isolated the variable declarations and local expressions in a temporary root. This let Terraform evaluate network policy and reject invalid input without starting AzureRM. [All six tests passed](../../evidence/local/2026-12-23-offline.txt). The original provider check remains open until both full roots validate in a compatible runtime.

## Diagnostic reference for a live deployment

| Symptom | First distinction to establish |
|---|---|
| Subscription or permission error | Confirm the active subscription, then distinguish resource creation from role assignment rights |
| Account name unavailable | Determine whether the existing account belongs to this state before renaming anything |
| VM size unavailable | Separate regional SKU restrictions from quota exhaustion |
| SSH timeout | Verify VM state, source /32 and effective NSG. An authentication error means TCP was reachable |
| Public DNS result | Check the zone link, zone group and record against the Terraform endpoint output |
| Blob 403 | Check private DNS, identity selection, scope and role propagation before assessing network denial |
| Unexpected replacement | Compare backend, workspace, state address and existing resource ID before approval |
| State lock | Identify any active writer and verify ownership before considering manual intervention |

[Verification plan](../testing/test-plan.md) · [State controls](state-management.md)
