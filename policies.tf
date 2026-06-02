# Workspace gap: the AzureRM provider does not expose workspace-scoped variants for api_policy or
# api_tag. Both land at the service root regardless of workspace_id.

resource "azurerm_api_management_api_policy" "this" {
  count = var.policy_xml != null ? 1 : 0

  api_name            = azurerm_api_management_api.this.name
  api_management_name = local.parsed.api_management.name
  resource_group_name = local.parsed.api_management.resource_group_name
  xml_content         = var.policy_xml

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_policy"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_policy"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_policy"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_policy"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_api_tag" "this" {
  for_each = toset(var.tags)

  api_id = azurerm_api_management_api.this.id
  name   = each.value

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_tag"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_tag"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_tag"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
