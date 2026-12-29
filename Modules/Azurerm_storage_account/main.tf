resource "azurerm_resource_group" "backend-rg" {
  name     = "rg-dev-backend"
  location = "Central India"
}

resource "azurerm_storage_account" "backend-sa" {
  name                     = "sadevbackendci"
  resource_group_name      = azurerm_resource_group.backend-rg.name
  location                 = azurerm_resource_group.backend-rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "dev"
  }
}

resource "azurerm_storage_container" "backend-container" {
  name                  = "dev-tfstate-container"
  storage_account_id    = azurerm_storage_account.backend-sa.id
  container_access_type = "private"
}