resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  for_each = local.spokes

  name                      = "peer-hub-to-${each.key}"
  resource_group_name       = azurerm_resource_group.connectivity.name
  virtual_network_name      = azurerm_virtual_network.hub.name
  remote_virtual_network_id = module.spoke[each.key].vnet_id

  allow_virtual_network_access = true

  depends_on = [
    module.spoke,
    azurerm_subnet.management,
    azurerm_subnet_network_security_group_association.app,
    azurerm_subnet_network_security_group_association.data
  ]
}

resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  for_each = local.spokes

  name                      = "peer-${each.key}-to-hub"
  resource_group_name       = module.spoke[each.key].resource_group_name
  virtual_network_name      = module.spoke[each.key].vnet_name
  remote_virtual_network_id = azurerm_virtual_network.hub.id

  allow_virtual_network_access = true

  depends_on = [
    module.spoke,
    azurerm_subnet.management,
    azurerm_subnet_network_security_group_association.app,
    azurerm_subnet_network_security_group_association.data
  ]
}