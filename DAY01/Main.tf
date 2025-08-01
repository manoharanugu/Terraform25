provider "azurerm" {
  features {}
  subscription_id = "8c25fe1d-f76c-4886-a0d0-80f92a995f91"
}

# Create a resource group
resource "azurerm_resource_group" "rg" {
  name     = "my-resource-group"
  location = "eastus"
}

# Create a storage account
resource "azurerm_storage_account" "sa" {
  name                     = "mystorageaccountmanu"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}