resource "azurerm_storage_account" "business" {
  name                            = var.storage_account_name
  resource_group_name             = azurerm_resource_group.greenfield.name
  location                        = azurerm_resource_group.greenfield.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  public_network_access_enabled   = var.storage_public_network_access
  shared_access_key_enabled       = false
  blob_properties {
    versioning_enabled = true
    delete_retention_policy {
      days = 7
    }
    container_delete_retention_policy {
      days = 7
    }
  }
}
resource "azurerm_storage_container" "business" {
  for_each = toset([
    "product-images", "business-documents", "delivery-records"
  ])
  name                  = each.value
  storage_account_id    = azurerm_storage_account.business.id
  container_access_type = "private"
}

resource "azurerm_private_dns_zone" "blob" {
  name                = "privatelink.blob.core.windows.net"
  resource_group_name = azurerm_resource_group.greenfield.name
}
resource "azurerm_private_dns_zone_virtual_network_link" "blob" {
  name                  = "link-greenfield-blob"
  resource_group_name   = azurerm_resource_group.greenfield.name
  private_dns_zone_name = azurerm_private_dns_zone.blob.name
  virtual_network_id    = azurerm_virtual_network.greenfield.id
  registration_enabled  = false
}
resource "azurerm_private_endpoint" "blob" {
  name                = "pe-greenfield-blob"
  location            = azurerm_resource_group.greenfield.location
  resource_group_name = azurerm_resource_group.greenfield.name
  subnet_id           = azurerm_subnet.tier["mgmt"].id
  private_service_connection {
    name                           = "psc-greenfield-blob"
    private_connection_resource_id = azurerm_storage_account.business.id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }
  private_dns_zone_group {
    name                 = "blob"
    private_dns_zone_ids = [azurerm_private_dns_zone.blob.id]
  }
}

resource "azurerm_role_assignment" "management_blob" {
  scope                = azurerm_storage_account.business.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_linux_virtual_machine.management.identity[0].principal_id
  principal_type       = "ServicePrincipal"
}
