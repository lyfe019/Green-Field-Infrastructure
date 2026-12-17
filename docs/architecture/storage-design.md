# Storage design
Standard LRS StorageV2, private containers `product-images`, `business-documents`, `delivery-records`. TLS 1.2 minimum, shared keys and anonymous access disabled. Public network access defaults to disabled in this scaffold. Container creation uses the ARM resource ID. Private DNS zone `privatelink.blob.core.windows.net` links to the VNet; clients use the normal Blob hostname. The VM identity receives Storage Blob Data Contributor. Versioning and seven-day soft deletion are not a full backup strategy.
<!-- ![Private storage](../../diagrams/private-storage-access.svg) -->
