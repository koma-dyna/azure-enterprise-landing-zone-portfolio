resource "azurerm_network_security_group" "app" {
  for_each = local.spokes

  name                = "nsg-lab01-${each.key}-app"
  location            = module.spoke[each.key].location
  resource_group_name = module.spoke[each.key].resource_group_name

  security_rule {
    name                       = "Allow-Management-HTTPS"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = var.management_subnet
    destination_address_prefix = each.value.app_subnet
  }

  security_rule {
    name                       = "Deny-Other-Inbound"
    priority                   = 4000
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = merge(local.tags, { Environment = each.key })
}

resource "azurerm_network_security_group" "data" {
  for_each = local.spokes

  name                = "nsg-lab01-${each.key}-data"
  location            = module.spoke[each.key].location
  resource_group_name = module.spoke[each.key].resource_group_name

  security_rule {
    name                       = "Allow-App-SQL"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "1433"
    source_address_prefix      = each.value.app_subnet
    destination_address_prefix = each.value.data_subnet
  }

  security_rule {
    name                       = "Deny-Other-Inbound"
    priority                   = 4000
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = merge(local.tags, { Environment = each.key })
}

resource "azurerm_subnet_network_security_group_association" "app" {
  for_each = local.spokes

  subnet_id                 = module.spoke[each.key].app_subnet_id
  network_security_group_id = azurerm_network_security_group.app[each.key].id
}

resource "azurerm_subnet_network_security_group_association" "data" {
  for_each = local.spokes

  subnet_id                 = module.spoke[each.key].data_subnet_id
  network_security_group_id = azurerm_network_security_group.data[each.key].id
}