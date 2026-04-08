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

  tags = azurerm_resource_group.rg.tags
}

resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-test-deployment"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = ["10.0.0.0/16"]

  tags = azurerm_resource_group.rg.tags
}
