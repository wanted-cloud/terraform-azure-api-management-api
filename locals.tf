locals {
  // Here you can define module metadata
  definitions = {
    tags = { ManagedBy = "Terraform" }
  }

  # Azure resource IDs follow the canonical path
  # /subscriptions/<sub>/resourceGroups/<rg>/providers/Microsoft.ApiManagement/service/<name>[/workspaces/<workspace>]
  # so the resource group sits at index 4 and the API Management service name at index 8.
  parsed = {
    api_management = {
      resource_group_name = split("/", var.api_management_id)[4]
      name                = split("/", var.api_management_id)[8]
    }
  }

  workspace_enabled = var.workspace_id != null
}
