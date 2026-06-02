output "api_id" {
  description = "Resource ID of the API."
  value       = azurerm_api_management_api.this.id
}

output "api_name" {
  description = "Name of the API."
  value       = azurerm_api_management_api.this.name
}

output "api_revision" {
  description = "Revision identifier of the API."
  value       = azurerm_api_management_api.this.revision
}

output "api_path" {
  description = "Relative URL path of the API at the gateway."
  value       = azurerm_api_management_api.this.path
}

output "version_set_id" {
  description = "Resource ID of the associated API Version Set. Echoes the caller-provided value when `version_set_id` is set, otherwise returns the ID of the version set created by this module. Null when neither applies."
  value = try(
    coalesce(
      var.version_set_id,
      one(azurerm_api_management_api_version_set.this[*].id),
      one(azurerm_api_management_workspace_api_version_set.this[*].id),
    ),
    null,
  )
}

output "operation_ids" {
  description = "Map of operation name to operation resource ID."
  value       = { for k, v in azurerm_api_management_api_operation.this : k => v.id }
}

output "schema_ids" {
  description = "Map of schema_id to schema resource ID."
  value       = { for k, v in azurerm_api_management_api_schema.this : k => v.id }
}

output "product_links" {
  description = "Map of product_id to product-link resource ID."
  value       = { for k, v in azurerm_api_management_product_api.this : k => v.id }
}
