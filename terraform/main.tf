resource "azurerm_resource_group" "connectivity" {
  name     = "rg-lab01-connectivity"
  location = var.location

  tags = local.tags
}

resource "azurerm_virtual_network" "hub" {
  name                = "vnet-lab01-hub-01"
  location            = azurerm_resource_group.connectivity.location
  resource_group_name = azurerm_resource_group.connectivity.name
  address_space       = [var.hub_address_space]

  tags = local.tags
}

resource "azurerm_subnet" "management" {
  name                 = "snet-management-01"
  resource_group_name  = azurerm_resource_group.connectivity.name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = [var.management_subnet]
}

locals {
  tags = {
    Project     = "LAB01"
    Environment = "Lab"
    Owner       = "Maksym"
    Purpose     = "AzureLandingZone"
    CostCenter  = "Training"
    ManagedBy   = "Terraform"
  }
}