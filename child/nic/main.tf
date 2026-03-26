resource "azurerm_network_interface" "time" {
  name                = "babu-nic"
  location            = "centralindia"
  resource_group_name = "telenor"

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.manto.id
    private_ip_address_allocation = "Dynamic"
  }
}
data "azurerm_subnet" "manto" {
  name                 = "sb1"
  virtual_network_name = "mango"
  resource_group_name  = "telenor"
}