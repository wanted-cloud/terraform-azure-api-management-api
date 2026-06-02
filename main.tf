/*
 * # wanted-cloud/terraform-azure-api-management-api
 *
 * Terraform building block managing an Azure API Management API and its associated sub-resources (version sets, operations, policies, schemas, diagnostics, product links, releases, tags).
 */

resource "azurerm_api_management_api" "this" {
  name                = var.name
  resource_group_name = local.parsed.api_management.resource_group_name
  api_management_name = local.parsed.api_management.name

  revision     = var.revision
  display_name = var.display_name
  path         = var.path
  protocols    = var.protocols
  api_type     = var.api_type

  description           = var.description
  service_url           = var.service_url
  subscription_required = var.subscription_required
  terms_of_service_url  = var.terms_of_service_url

  # Prefer the externally-supplied version_set_id, otherwise wire the one we create. Null when neither is set.
  version_set_id = try(
    coalesce(
      var.version_set_id,
      try(azurerm_api_management_api_version_set.this[0].id, null),
      try(azurerm_api_management_workspace_api_version_set.this[0].id, null),
    ),
    null,
  )
  version = var.api_version

  dynamic "import" {
    for_each = var.import != null ? [var.import] : []
    content {
      content_format = import.value.content_format
      content_value  = import.value.content_value

      dynamic "wsdl_selector" {
        for_each = import.value.wsdl_selector != null ? [import.value.wsdl_selector] : []
        content {
          service_name  = wsdl_selector.value.service_name
          endpoint_name = wsdl_selector.value.endpoint_name
        }
      }
    }
  }

  dynamic "subscription_key_parameter_names" {
    for_each = var.subscription_key_parameter_names != null ? [var.subscription_key_parameter_names] : []
    content {
      header = subscription_key_parameter_names.value.header
      query  = subscription_key_parameter_names.value.query
    }
  }

  dynamic "oauth2_authorization" {
    for_each = var.oauth2_authorization != null ? [var.oauth2_authorization] : []
    content {
      authorization_server_name = oauth2_authorization.value.authorization_server_name
      scope                     = oauth2_authorization.value.scope
    }
  }

  dynamic "openid_authentication" {
    for_each = var.openid_authentication != null ? [var.openid_authentication] : []
    content {
      openid_provider_name         = openid_authentication.value.openid_provider_name
      bearer_token_sending_methods = openid_authentication.value.bearer_token_sending_methods
    }
  }

  dynamic "license" {
    for_each = var.license != null ? [var.license] : []
    content {
      name = license.value.name
      url  = license.value.url
    }
  }

  dynamic "contact" {
    for_each = var.contact != null ? [var.contact] : []
    content {
      name  = contact.value.name
      email = contact.value.email
      url   = contact.value.url
    }
  }

  lifecycle {
    precondition {
      condition     = !(var.version_set_id != null && var.version_set != null)
      error_message = "version_set_id and version_set are mutually exclusive — provide one or the other, not both."
    }
    precondition {
      condition     = var.api_version == null || var.version_set_id != null || var.version_set != null
      error_message = "api_version requires either version_set_id or version_set to be set."
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_api"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
