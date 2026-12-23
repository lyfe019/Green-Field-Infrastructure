resource "azurerm_public_ip" "management" {
  name                = "pip-greenfield-mgmt"
  location            = azurerm_resource_group.greenfield.location
  resource_group_name = azurerm_resource_group.greenfield.name
  allocation_method   = "Static"
  sku                 = "Standard"
}
resource "azurerm_network_interface" "management" {
  name                = "nic-greenfield-mgmt"
  location            = azurerm_resource_group.greenfield.location
  resource_group_name = azurerm_resource_group.greenfield.name
  ip_configuration {
    name                          = "primary"
    subnet_id                     = azurerm_subnet.tier["mgmt"].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.management.id
  }
  depends_on = [
    azurerm_subnet_network_security_group_association.tier,
    azurerm_network_security_rule.allow,
    azurerm_network_security_rule.deny_other
  ]
}

resource "azurerm_linux_virtual_machine" "management" {
  name                            = "vm-greenfield-mgmt"
  resource_group_name             = azurerm_resource_group.greenfield.name
  location                        = azurerm_resource_group.greenfield.location
  size                            = var.vm_size
  admin_username                  = "azureuser"
  disable_password_authentication = true
  network_interface_ids           = [azurerm_network_interface.management.id]
  admin_ssh_key {
    username   = "azureuser"
    public_key = file(pathexpand(var.ssh_public_key_path))
  }
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
  identity {
    type = "SystemAssigned"
  }
}
