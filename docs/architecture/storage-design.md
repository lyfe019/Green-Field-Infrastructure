# Private Blob Storage

The business account stores product images, business documents and delivery records separately from the VM. It uses Standard LRS, TLS 1.2 or later, private containers, versioning and seven-day soft deletion for blobs and containers. Shared keys and anonymous access are disabled. The public network setting defaults to disabled.

![Private DNS, HTTPS path and VM identity permissions](../../diagrams/private-storage-access.svg)

1. The VM resolves the account's normal Blob hostname. The VNet link makes the private zone visible and the endpoint zone group maintains the A record.
2. The client connects over TCP 443 to the endpoint in the management subnet. The endpoint targets the Blob service. The storage account itself sits outside the VNet.
3. The VM obtains a token through its system-assigned identity. The account-level Storage Blob Data Contributor role permits access across all three containers. Limit scope further if workloads need different permissions.

Terraform creates the containers through the Resource Manager API using `storage_account_id`. The operator's deployment permissions and the VM's data access are separate. Use [T06–T08](../testing/test-plan.md) to distinguish DNS, authorization and network restrictions. Retention does not replace independent backup.

References include [Azure private endpoints for Storage](https://learn.microsoft.com/en-us/azure/storage/common/storage-private-endpoints) and the [AzureRM container resource](https://registry.terraform.io/providers/hashicorp/azurerm/4.81.0/docs/resources/storage_container).
