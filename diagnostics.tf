# Workspace gap: the AzureRM provider does not expose a workspace-scoped api_diagnostic variant.
# Diagnostics land at the service root regardless of workspace_id.

resource "azurerm_api_management_api_diagnostic" "this" {
  count = var.diagnostic != null ? 1 : 0

  identifier                = var.diagnostic.identifier
  resource_group_name       = local.parsed.api_management.resource_group_name
  api_management_name       = local.parsed.api_management.name
  api_name                  = azurerm_api_management_api.this.name
  api_management_logger_id  = var.diagnostic.api_management_logger_id
  sampling_percentage       = var.diagnostic.sampling_percentage
  always_log_errors         = var.diagnostic.always_log_errors
  log_client_ip             = var.diagnostic.log_client_ip
  verbosity                 = var.diagnostic.verbosity
  http_correlation_protocol = var.diagnostic.http_correlation_protocol
  operation_name_format     = var.diagnostic.operation_name_format

  dynamic "frontend_request" {
    for_each = var.diagnostic.frontend_request != null ? [var.diagnostic.frontend_request] : []
    content {
      body_bytes     = frontend_request.value.body_bytes
      headers_to_log = frontend_request.value.headers_to_log
    }
  }

  dynamic "frontend_response" {
    for_each = var.diagnostic.frontend_response != null ? [var.diagnostic.frontend_response] : []
    content {
      body_bytes     = frontend_response.value.body_bytes
      headers_to_log = frontend_response.value.headers_to_log
    }
  }

  dynamic "backend_request" {
    for_each = var.diagnostic.backend_request != null ? [var.diagnostic.backend_request] : []
    content {
      body_bytes     = backend_request.value.body_bytes
      headers_to_log = backend_request.value.headers_to_log
    }
  }

  dynamic "backend_response" {
    for_each = var.diagnostic.backend_response != null ? [var.diagnostic.backend_response] : []
    content {
      body_bytes     = backend_response.value.body_bytes
      headers_to_log = backend_response.value.headers_to_log
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_diagnostic"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_diagnostic"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_diagnostic"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_diagnostic"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
