resource "azurerm_resource_group" "rg" {
  name     = "rg-test-deployment"
  location = "eastus2"

  tags = {
    environment = "test"
    managed_by  = "terraform"
  }
}

resource "azurerm_network_watcher" "nw" {
  name                = "nw-test-deployment"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}
