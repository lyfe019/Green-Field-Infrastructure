# Private access to business records

The design separates the lifetime of business files from the lifetime of the host. I defined three private containers, `product-images`, `business-documents` and `delivery-records`, in a Standard LRS account.

![DNS resolution, private HTTPS connection and identity authorization](../../diagrams/private-storage-access.svg)

## Three controls on a single request

1. **Name resolution.** The VNet link exposes the private zone to the VM. The endpoint zone group maintains the A record. Clients keep the normal Blob hostname.
2. **Network path.** The private address belongs to the management subnet. HTTPS reaches the Blob service through Private Link. The account defaults to disabled public network access.
3. **Authorization.** The VM’s system-assigned identity has Storage Blob Data Contributor at account scope. Shared keys and anonymous access are disabled. Terraform uses the account resource ID to create containers through the Resource Manager API.

The account enforces a minimum of TLS 1.2. Versioning and seven-day retention for deleted blobs and containers offer short-term recovery. A production recovery objective would also require independent backups and restore testing.

## Trade-off

One account-level role gives the diagnostic VM read, write and delete privileges across all three containers. I would separate the future services by identity and scope each role to its required container. [T06–T08](../testing/test-plan.md) isolate DNS, data access and public network denial.

[Storage implementation](../../infrastructure/storage.tf) · [Azure Private Link reference](https://learn.microsoft.com/en-us/azure/storage/common/storage-private-endpoints) · [Container provider reference](https://registry.terraform.io/providers/hashicorp/azurerm/4.81.0/docs/resources/storage_container)
