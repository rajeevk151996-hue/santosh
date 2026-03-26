resource "azurerm_public_ip" "bhavya" {
  name                = "jyotiip"
  resource_group_name = "telenor"
  location            = "centralindia"
  allocation_method   = "Static"
}