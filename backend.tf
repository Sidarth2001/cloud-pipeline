terraform {
  backend "azurerm" {
    resource_group_name  = "devops-resource-group"
    storage_account_name = "devopsstorage82883" # Replace with your actual storage account name
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}