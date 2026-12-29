terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
backend "azurerm" {
    resource_group_name  = "rg-dev-backend"
    storage_account_name = "sadevbackendci"
    container_name       = "dev-tfstate-container"
    key                  = "backend.terraform.tfstate"
    use_azuread_auth     = false
  }

}


provider "azurerm" {
  features {}
}