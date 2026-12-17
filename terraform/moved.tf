moved {
  from = azurerm_resource_group.spoke["dev"]
  to   = module.spoke["dev"].azurerm_resource_group.this
}

moved {
  from = azurerm_resource_group.spoke["prod"]
  to   = module.spoke["prod"].azurerm_resource_group.this
}

moved {
  from = azurerm_virtual_network.spoke["dev"]
  to   = module.spoke["dev"].azurerm_virtual_network.this
}

moved {
  from = azurerm_virtual_network.spoke["prod"]
  to   = module.spoke["prod"].azurerm_virtual_network.this
}

moved {
  from = azurerm_subnet.app["dev"]
  to   = module.spoke["dev"].azurerm_subnet.app
}

moved {
  from = azurerm_subnet.app["prod"]
  to   = module.spoke["prod"].azurerm_subnet.app
}

moved {
  from = azurerm_subnet.data["dev"]
  to   = module.spoke["dev"].azurerm_subnet.data
}

moved {
  from = azurerm_subnet.data["prod"]
  to   = module.spoke["prod"].azurerm_subnet.data
}