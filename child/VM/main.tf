resource "azurerm_linux_virtual_machine" "raj" {
  name                = "doll-machine"
  resource_group_name = "telenor"
  location            = "central india"
  size                = "Standard_D2s_v3"
  admin_username      = "adminuser"
  admin_password = "babu@1234"
  network_interface_ids = [data.azurerm_network_interface.time.id
  ]
disable_password_authentication = false
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
data "azurerm_network_interface" "time" {
  name                = "babu-nic"
  resource_group_name = "telenor"
}

