terraform {
  required_version = ">= 1.0.0"
  backend "azurerm" {
    resource_group_name = "RG"         
    storage_account_name = "santostorage01"                                 
    container_name       = "santocontainer"                                  
    key                  = "prod.terraform.tfstate"                  
  }

  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
}

provider "azurerm" {
    features {}
    subscription_id = "b7ed63eb-3649-4e11-b040-928dc6487330" 
  # Configuration options
}
