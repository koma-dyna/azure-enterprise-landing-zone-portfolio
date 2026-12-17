data "azurerm_resource_group" "governance" {
  for_each = toset([
    "rg-lab01-connectivity",
    "rg-lab01-dev",
    "rg-lab01-prod"
  ])

  name = each.key

  depends_on = [
    azurerm_resource_group.connectivity,
    module.spoke
  ]
}

resource "azurerm_resource_group_policy_assignment" "allowed_locations" {
  for_each = data.azurerm_resource_group.governance

  name                 = "lab01-allowed-locations"
  display_name         = "LAB01 - Allowed Azure Regions"
  resource_group_id    = each.value.id
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c"

  parameters = jsonencode({
    listOfAllowedLocations = {
      value = ["westeurope", "northeurope"]
    }
    effect = {
      value = "Deny"
    }
  })
}