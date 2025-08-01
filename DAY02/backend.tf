terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstatestorage1016"
    container_name       = "tfstate-container"
    key                  = "dev.terraform.tfstate"
  }
}