locals {
  spokes = var.spokes
}

module "spoke" {
  source   = "./modules/spoke"
  for_each = local.spokes

  environment   = each.key
  location      = var.location
  address_space = each.value.address_space
  app_subnet    = each.value.app_subnet
  data_subnet   = each.value.data_subnet

  tags = merge(local.tags, {
    Environment = each.key
  })
}