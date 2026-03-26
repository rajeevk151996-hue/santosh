resource "azurerm_subnet" "manto" {
  name                 = "sb1"
  resource_group_name  = "telenor"
  virtual_network_name = "mango"
  address_prefixes     = ["10.0.2.0/24"]
}
