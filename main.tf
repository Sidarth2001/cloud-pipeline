provider "azurerm" {
  features {}
    subscription_id = "e483fd5d-3aef-4445-aecc-63a5902f45d0"

}

resource "azurerm_resource_group" "devops_rg" {
  name     = "devops-resource-group"
  location = "East US"
}

resource "azurerm_storage_account" "devops_sa" {
  name                     = "devopsstorage${random_integer.rand.result}" # must be globally unique
  resource_group_name      = azurerm_resource_group.devops_rg.name
  location                 = azurerm_resource_group.devops_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}


resource "random_integer" "rand" {
  min = 10000
  max = 99999
}

resource "azurerm_storage_container" "tfstate" {
  name                  = "tfstate"
storage_account_id = azurerm_storage_account.devops_sa.id
  container_access_type = "private"
}

