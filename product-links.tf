# Workspace gap: the AzureRM provider does not expose a workspace-scoped product_api variant.
# Product links land at the service root regardless of workspace_id.

resource "azurerm_api_management_product_api" "this" {
  for_each = toset(var.product_ids)

  product_id          = each.value
  api_name            = azurerm_api_management_api.this.name
  api_management_name = local.parsed.api_management.name
  resource_group_name = local.parsed.api_management.resource_group_name

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_api"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_api"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_api"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
