# Network security

Each subnet has its own network security group (NSG). The [rule map](../../infrastructure/locals.tf) supplies eight TCP allow rules. [security.tf](../../infrastructure/security.tf) creates the groups, associations, allow rules and one final inbound deny on each group.

![TCP sources, destination tiers, ports, priorities and blocked examples](../../diagrams/network-security.svg)

## Reading the rules

Azure evaluates lower priority numbers first. For example, the database NSG accepts application traffic on 5432 at priority 100 and management SSH at 120. A new connection from the web subnet to 5432 matches neither. Priority 4000 denies it before the default VNet allow can apply.

The VM accepts key-based SSH from the configured administrator IPv4 /32. Outbound rules retain Azure defaults. NSGs are stateful, so responses to allowed traffic need no separate reverse rule. Reserved tiers have no listening services. Exposure of the web tier would also require an ingress path.

## Private endpoint exception

The management subnet uses the provider default of disabled private endpoint network policies. Its inbound NSG rules protect the VM. They do not filter traffic to the Blob private endpoint. Any client with network reachability still needs suitable storage permissions. The diagram's HTTPS path describes the intended client, without enforcing exclusive VM access at the network layer.

For production, evaluate private administration, dedicated endpoint policies and outbound filtering. See [Microsoft's NSG overview](https://learn.microsoft.com/en-us/azure/virtual-network/network-security-groups-overview) and the [AzureRM subnet reference](https://registry.terraform.io/providers/hashicorp/azurerm/4.81.0/docs/resources/subnet).
