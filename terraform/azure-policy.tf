resource "azurerm_policy_assignment" "deny_public_ip" {
  name                 = "${var.prefix}-deny-public-ip"
  scope                = azurerm_resource_group.rg.id
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/1f3afdf9-5fb1-42d7-9e5b-7d0f0f2a1a10"

  parameters = <<PARAMS
{
  "effect": {
    "value": "Deny"
  }
}
PARAMS
}
