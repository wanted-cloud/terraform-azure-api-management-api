# Workspace gap: the AzureRM provider does not expose a workspace-scoped api_schema variant.
# Schemas land at the service root regardless of workspace_id.

resource "azurerm_api_management_api_schema" "this" {
  for_each = var.schemas

  schema_id           = each.key
  api_name            = azurerm_api_management_api.this.name
  api_management_name = local.parsed.api_management.name
  resource_group_name = local.parsed.api_management.resource_group_name
  content_type        = each.value.content_type
  value               = each.value.value

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_schema"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_schema"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_schema"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_schema"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
