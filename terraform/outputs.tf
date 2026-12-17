output "hub_vnet_name" {
  description = "Hub virtual network name"
  value       = azurerm_virtual_network.hub.name
}

output "spoke_vnet_names" {
  description = "Spoke virtual network names"

  value = {
    for env, spoke in module.spoke :
    env => spoke.vnet_name
  }
}

output "spoke_address_spaces" {
  description = "Spoke network address spaces"

  value = {
    for env, spoke in var.spokes :
    env => spoke.address_space
  }
}