# Network security | Can the web tier reach the database?

I made the answer explicit in code. A web host may initiate a connection to the application subnet on TCP 8080. Only the application subnet has an allow rule for database traffic on TCP 5432. Management retains a separate SSH path.

![Inbound policy showing all allow rules and the final deny in each NSG](../../diagrams/network-security.svg)

## Evaluating a database connection

| Source | Destination | First matching rule | Expected decision |
|---|---|---|---|
| Application subnet | Database TCP 5432 | db-app, priority 100 | Allow |
| Management subnet | Database TCP 22 | db-admin, priority 120 | Allow |
| Web subnet | Database TCP 5432 | deny-other-inbound, priority 4000 | Deny |
| Management subnet | Database TCP 5432 | deny-other-inbound, priority 4000 | Deny |

The [policy map](../../infrastructure/locals.tf) supplies eight TCP allows. [Terraform](../../infrastructure/security.tf) generates one deny per subnet ahead of Azure’s default VNet allow. Existing connections are stateful. A new connection is the meaningful test after a rule change.

## Limits of the policy

The management NSG protects the VM. Private endpoint network policies use the disabled default, so the management NSG does not restrict access to the Blob endpoint. Storage still requires authorization. Outbound traffic retains the platform defaults.

I would add explicit egress control and private administration before using this pattern for sensitive production workloads. [T11](../testing/test-plan.md) requires live listeners on temporary tier hosts.

[Azure NSG reference](https://learn.microsoft.com/en-us/azure/virtual-network/network-security-groups-overview) · [AzureRM subnet reference](https://registry.terraform.io/providers/hashicorp/azurerm/4.81.0/docs/resources/subnet)
