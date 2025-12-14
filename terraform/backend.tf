terraform {
  backend "azurerm" {
    resource_group_name  = "rg-devops-tfstate"
    storage_account_name = "stgdevopstfstate1"
    container_name       = "tfstatefile"
  }
}