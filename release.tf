# Workspace gap: the AzureRM provider does not expose a workspace-scoped api_release variant.
# Releases land at the service root regardless of workspace_id.

resource "azurerm_api_management_api_release" "this" {
  count = var.release != null ? 1 : 0

  name   = var.release.name
  api_id = azurerm_api_management_api.this.id
  notes  = var.release.notes

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_release"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_release"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_release"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_release"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
