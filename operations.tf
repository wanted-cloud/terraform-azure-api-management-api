# Workspace gap: the AzureRM provider does not expose workspace-scoped variants of api_operation,
# api_operation_policy, or api_operation_tag. Operations therefore land at the service root even
# when workspace_id is set. Track upstream provider work or use azapi/ARM for full workspace isolation.

resource "azurerm_api_management_api_operation" "this" {
  for_each = { for op in var.operations : op.name => op }

  operation_id        = each.value.name
  api_name            = azurerm_api_management_api.this.name
  api_management_name = local.parsed.api_management.name
  resource_group_name = local.parsed.api_management.resource_group_name
  display_name        = each.value.display_name
  method              = each.value.method
  url_template        = each.value.url_template
  description         = each.value.description

  dynamic "request" {
    for_each = each.value.request != null ? [each.value.request] : []
    content {
      description = request.value.description

      dynamic "header" {
        for_each = coalesce(request.value.header, [])
        content {
          name          = header.value.name
          required      = header.value.required
          type          = header.value.type
          description   = header.value.description
          default_value = header.value.default_value
          values        = header.value.values
        }
      }

      dynamic "query_parameter" {
        for_each = coalesce(request.value.query_parameter, [])
        content {
          name          = query_parameter.value.name
          required      = query_parameter.value.required
          type          = query_parameter.value.type
          description   = query_parameter.value.description
          default_value = query_parameter.value.default_value
          values        = query_parameter.value.values
        }
      }

      dynamic "representation" {
        for_each = coalesce(request.value.representation, [])
        content {
          content_type = representation.value.content_type
          schema_id    = representation.value.schema_id
          type_name    = representation.value.type_name
        }
      }
    }
  }

  dynamic "response" {
    for_each = coalesce(each.value.response, [])
    content {
      status_code = response.value.status_code
      description = response.value.description

      dynamic "header" {
        for_each = coalesce(response.value.header, [])
        content {
          name          = header.value.name
          required      = header.value.required
          type          = header.value.type
          description   = header.value.description
          default_value = header.value.default_value
          values        = header.value.values
        }
      }

      dynamic "representation" {
        for_each = coalesce(response.value.representation, [])
        content {
          content_type = representation.value.content_type
          schema_id    = representation.value.schema_id
          type_name    = representation.value.type_name
        }
      }
    }
  }

  dynamic "template_parameter" {
    for_each = coalesce(each.value.template_parameter, [])
    content {
      name          = template_parameter.value.name
      required      = template_parameter.value.required
      type          = template_parameter.value.type
      description   = template_parameter.value.description
      default_value = template_parameter.value.default_value
      values        = template_parameter.value.values
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_api_operation_policy" "this" {
  for_each = {
    for op in var.operations : op.name => op
    if op.policy_xml != null
  }

  api_name            = azurerm_api_management_api.this.name
  api_management_name = local.parsed.api_management.name
  resource_group_name = local.parsed.api_management.resource_group_name
  operation_id        = azurerm_api_management_api_operation.this[each.key].operation_id
  xml_content         = each.value.policy_xml

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation_policy"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation_policy"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation_policy"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation_policy"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_api_operation_tag" "this" {
  for_each = {
    for pair in flatten([
      for op in var.operations : [
        for t in coalesce(op.tags, []) : {
          operation_name = op.name
          tag_name       = t
        }
      ]
    ]) : "${pair.operation_name}/${pair.tag_name}" => pair
  }

  api_operation_id = azurerm_api_management_api_operation.this[each.value.operation_name].id
  name             = each.value.tag_name
  display_name     = each.value.tag_name

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation_tag"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation_tag"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation_tag"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_api_operation_tag"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
