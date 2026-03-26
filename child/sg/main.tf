resource "azurerm_storage_account" "mahindra" {
  name                     = "sg15695"
  resource_group_name      = "telenor"
  location                 = "centralindia"
  account_tier             = "Standard"
  account_replication_type = "GRS"
}