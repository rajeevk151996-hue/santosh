resource "azurerm_virtual_network" "ramu" {
  name                = "mango"
  address_space       = ["10.0.0.0/16"]
  location            = "centralindia"
  resource_group_name = "telenor"
}