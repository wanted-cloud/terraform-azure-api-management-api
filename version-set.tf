resource "azurerm_api_management_api_version_set" "this" {
  count = var.version_set != null && !local.workspace_enabled ? 1 : 0

  name                = var.version_set.name
  resource_group_name = local.parsed.api_management.resource_group_name
  api_management_name = local.parsed.api_management.name
  display_name        = var.version_set.display_name
  versioning_scheme   = var.version_set.versioning_scheme
  description         = var.version_set.description
  version_header_name = var.version_set.version_header_name
  version_query_name  = var.version_set.version_query_name

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_version_set"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_version_set"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_version_set"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_version_set"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

# Only this version set variant currently has a workspace-scoped counterpart in the AzureRM provider.
resource "azurerm_api_management_workspace_api_version_set" "this" {
  count = var.version_set != null && local.workspace_enabled ? 1 : 0

  name                        = var.version_set.name
  api_management_workspace_id = var.workspace_id
  display_name                = var.version_set.display_name
  versioning_scheme           = var.version_set.versioning_scheme
  description                 = var.version_set.description
  version_header_name         = var.version_set.version_header_name
  version_query_name          = var.version_set.version_query_name

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_api_version_set"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_api_version_set"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_api_version_set"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_api_version_set"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
