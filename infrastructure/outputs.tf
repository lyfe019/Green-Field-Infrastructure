output "management_public_ip" {
  value = azurerm_public_ip.management.ip_address
}
output "management_private_ip" {
  value = azurerm_network_interface.management.private_ip_address
}

output "storage_account_name" {
  value = azurerm_storage_account.business.name
}
output "blob_endpoint_private_ip" {
  value = azurerm_private_endpoint.blob.private_service_connection[0].private_ip_address
}
